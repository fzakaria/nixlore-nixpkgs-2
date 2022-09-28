From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostwriter: 2.1.5 -> 2.2.0
Date: Wed, 28 Sep 2022 03:46:09 +0000
Message-ID: <191168.rc981913948@nixpkgs.nixlore.dev>
In-Reply-To: <191168.patch.4277bb4f94f1@nixpkgs.nixlore.dev>
References: <191168@nixpkgs.nixlore.dev> <191168.patch.4277bb4f94f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191168#discussion_r981913948
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ghostwriter/default.nix b/pkgs/applications/editors/ghostwriter/default.nix
> @@ -14,13 +14,13 @@
>  
>  mkDerivation rec {
>    pname = "ghostwriter";
> -  version = "2.1.5";
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "wereturtle";

Ghostwriter is apparently becoming a KDE project, and the new project URL is <https://github.com/KDE/ghostwriter>, so we can change this to `"KDE"`, and also alter `meta.changelog`.

(Looks like it will eventually [move to the KDE Gitlab](https://github.com/KDE/ghostwriter/issues/821#issuecomment-1257335313), but that's not done yet)
