From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Tue, 20 Jun 2023 10:49:30 +0000
Message-ID: <229210.rc1235086989@nixpkgs.nixlore.dev>
In-Reply-To: <229210.patch.177b17abb0af@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.patch.177b17abb0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1235086989
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdks/frameworks/11.3.0/fixups.nix b/pkgs/os-specific/darwin/apple-sdks/frameworks/11.3.0/fixups.nix
> @@ -0,0 +1,102 @@
> +# TODO(@connorbaker): Copied from 11.0 -- should be regenerated.

I'd prefer if we had a single declaration which handles version differences internally.

DRY.
