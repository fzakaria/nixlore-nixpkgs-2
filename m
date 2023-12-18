From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Mon, 18 Dec 2023 19:09:18 +0000
Message-ID: <236293.c1861370472@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-1861370472
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still working fine for me on 23.11 after fixing things on 23.05 (setting `unifiPackage = pkgs.unifi7; mongodbPackage = pkgs.mongodb-4_4;` and performing manual migration).
