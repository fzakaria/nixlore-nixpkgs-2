From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/scalameta-metals: 1.10.3 -> 1.10.4
Date: Mon, 26 Apr 2021 06:41:31 +0000
Message-ID: <120691.rc620011206@nixpkgs.nixlore.dev>
In-Reply-To: <120691.patch.d0a055fe90fc@nixpkgs.nixlore.dev>
References: <120691@nixpkgs.nixlore.dev> <120691.patch.d0a055fe90fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120691#discussion_r620011206
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -839,9 +839,8 @@ let
>          mktplcRef = {
>            name = "metals";
>            publisher = "scalameta";
> -          version = "1.10.3";
> -          sha256 = "0m4qm1z1j6gfqjjnxl8v48ga7zkaspjy3gcnkrch3aj4fyafjl09";
> -        };

I think you accidentally delete this bracket.
