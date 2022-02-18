From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headphones: 0.6.0-alpha.1 -> 0.6.0-beta.5
Date: Fri, 18 Feb 2022 23:17:43 +0000
Message-ID: <157708.r887831512@nixpkgs.nixlore.dev>
In-Reply-To: <157708@nixpkgs.nixlore.dev>
References: <157708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157708#pullrequestreview-887831512
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start your install phase with `runHook preInstall` and end it with `runHook postInstall`.

Could you also update `meta.license` to `licenses.gpl3Plus` please?
Just `gpl3` is a deprecated SPDX identifier.
