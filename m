From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-youtube: 3.2 -> 3.4
Date: Sun, 03 Oct 2021 14:05:08 +0000
Message-ID: <140365.rc720834098@nixpkgs.nixlore.dev>
In-Reply-To: <140365.patch.5895ece3b943@nixpkgs.nixlore.dev>
References: <140365@nixpkgs.nixlore.dev> <140365.patch.5895ece3b943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140365#discussion_r720834098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -2,12 +2,12 @@
> [...]
>    src = python3Packages.fetchPypi {
>      inherit version;
>      pname = "Mopidy-YouTube";
> -    sha256 = "0wmalfqnskglssq3gj6kkrq6h6c9yab503y72afhkm7n9r5c57zz";
> +    sha256 = "sha256-996MNByMcKq1woDGK6jsmAHS9TOoBrwSGgPmcShvTRw=";
>    };
>  
>    patchPhase = "sed s/bs4/beautifulsoup4/ -i setup.cfg";

Overriding patchPhase like this is forbidden, use postPatch instead.
