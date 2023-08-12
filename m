From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Sat, 12 Aug 2023 21:46:35 +0000
Message-ID: <247240.rc1292508015@nixpkgs.nixlore.dev>
In-Reply-To: <247240.rc1287753179@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev> <247240.rc1287753179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#discussion_r1292508015
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
> @@ -12,6 +12,8 @@
>  updates_url = "https://www.jetbrains.com/updates/updates.xml"
>  current_path = pathlib.Path(__file__).parent
>  versions_file_path = current_path.joinpath("versions.json").resolve()
> +fromVersions = {}
> +toVersions = {}

I guess the min/max calculation would not work with simple strings (see my explanation below).
