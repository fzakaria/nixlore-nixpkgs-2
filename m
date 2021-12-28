From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifine: 1.16.5_HD_U_G8 -> 1.18.1_HD_U_H4
Date: Tue, 28 Dec 2021 04:14:04 +0000
Message-ID: <152414.c1001859693@nixpkgs.nixlore.dev>
In-Reply-To: <152414@nixpkgs.nixlore.dev>
References: <152414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152414#issuecomment-1001859693
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the r-ryantm bot can handle non-free package updates (for example [vscode](https://github.com/NixOS/nixpkgs/pull/151161)), but you will need to add an updateScript for this package as https://repology.org/project/optifine/versions shows that only nixpkgs has this package so the bot cannot automatically figure out the latest version based on repology. And I think updateScript will also be needed for nixpkgs-upkeep.
