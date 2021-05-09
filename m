From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flavours: add missing libiconv dependency on darwin
Date: Sun, 09 May 2021 01:55:24 +0000
Message-ID: <122284.rc628819960@nixpkgs.nixlore.dev>
In-Reply-To: <122284.patch.d8458c456413@nixpkgs.nixlore.dev>
References: <122284@nixpkgs.nixlore.dev> <122284.patch.d8458c456413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122284#discussion_r628819960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
> @@ -18,6 +18,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/Misterio77/flavours";
>      changelog = "https://github.com/Misterio77/flavours/releases/tag/v${version}";
>      license = licenses.mit;
> +    broken = stdenv.hostPlatform.isDarwin;

do you mind adding a comment?
