From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:52:29 +0000
Message-ID: <143852.rc739806653@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.965fcab96939@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.965fcab96939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739806653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qt3d.json b/pkgs/development/libraries/qt-5/5.15/srcs/qt3d.json
> @@ -0,0 +1,9 @@
> +{
> +  "url": "https://invent.kde.org/qt/qt/qt3d.git",
> +  "rev": "7edec6e014de27b9dd03f63875c471aac606a918",
> +  "sha256": "0qv4vhciigqd8bnqzrs7y71ls7jx1p9cal2rh78m42qgskk1ci59",
> +  "fetchLFS": false,
> +  "fetchSubmodules": false,
> +  "deepClone": false,
> +  "leaveDotGit": false

If all of those are false we could also omit them.
