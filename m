From: "meain" <meain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: 0.0.7 -> 0.0.8
Date: Fri, 14 Jul 2023 05:15:55 +0000
Message-ID: <243371.r1529613754@nixpkgs.nixlore.dev>
In-Reply-To: <243371@nixpkgs.nixlore.dev>
References: <243371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243371#pullrequestreview-1529613754
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `--version` currently gets printed as `iamb 0.0.8 (VERGEN_IDEMPOTENT_OUTPUT)`. The data inside the bracket is supposed to be the git sha, but that is not available to us. This change was introduced in https://github.com/ulyssa/iamb/commit/2a573b6056caae91ddbb842c30e5c0d19608b86d . I am not sure what is the way forward here.

Should we leave it as it? Should we patch it out? One other [pattern I have seen](https://github.com/NixOS/nixpkgs/blob/f0d806cbda482f984cec37c0495eb7b8a7374686/pkgs/applications/networking/nym/default.nix#L66) is to set it to the git repo content's hash.

Reviewed-by: meain <meain@users.noreply.github.com>
