From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: fix build
Date: Wed, 30 Mar 2022 01:05:05 +0000
Message-ID: <166320.c1082512952@nixpkgs.nixlore.dev>
In-Reply-To: <166320@nixpkgs.nixlore.dev>
References: <166320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166320#issuecomment-1082512952
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix seems to be working only for the version of Clion 2021.3.3 in the newer version 2021.3.4 it works just fine and this fix breaks.
I am guessing that Clion maybe even accidentally renamed the folder for one version (that's not true it seems), but updating the newest version of Clion fixed this for me
(false I was just testing it wrongly)
