From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asouldocs: rename from peach, asouldocs: 0.9.8 -> 1.0.0
Date: Sun, 28 Aug 2022 18:24:45 +0000
Message-ID: <188673.rc956764563@nixpkgs.nixlore.dev>
In-Reply-To: <188673.patch.aaa42b9592ef@nixpkgs.nixlore.dev>
References: <188673@nixpkgs.nixlore.dev> <188673.patch.aaa42b9592ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188673#discussion_r956764563
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1030,6 +1030,7 @@ mapAliases ({
>    pdf2htmlEx = throw "pdf2htmlEx has been removed from nixpkgs, as it was unmaintained"; # Added 2020-11-03
>    pdfmod = throw "pdfmod has been removed"; # Added 2022-01-15
>    pdfread = throw "pdfread has been remove because it is unmaintained for years and the sources are no longer available"; # Added 2021-07-22
> +  peach = asouldocs; # Added 2022-08-28

Hello. I need a feedback:

Do you have any preference between throwing a "package has been renamed" error and aliasing peach to the new asouldocs package? (like done in this file)
