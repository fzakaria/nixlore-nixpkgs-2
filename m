From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] libreoffice: add update script and 7.2.5 -> 7.3.3 take two
Date: Sat, 28 May 2022 20:40:31 +0000
Message-ID: <175160.c1140326750@nixpkgs.nixlore.dev>
In-Reply-To: <175160@nixpkgs.nixlore.dev>
References: <175160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175160#issuecomment-1140326750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I am not convinced by your argument: We have always written an update-script in bash, therefore this is the only right way to do that and if there is no api, you should not write an update script because parsing html is fragile and not future proof. 

There are also update scripts and updaters written in perl and python and probably sed and awk script.

I am still with @7c6f434c: update script, yes please but not written in nix that determines the version at eval.
