From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildkite-agents: NixOS module fails if hostname is too long
Date: Sat, 21 May 2022 13:32:00 +0000
Message-ID: <173884.c1133634945@nixpkgs.nixlore.dev>
In-Reply-To: <173884@nixpkgs.nixlore.dev>
References: <173884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173884#issuecomment-1133634945
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set name to `name = builtins.trace "inner" "inner";` and it never traces; I'm wondering if there is some mixup of the `name` from the k/v pairs and the `name` attribute of the inner set.
