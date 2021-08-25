From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 11:44:20 +0000
Message-ID: <135313.c905425514@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905425514
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've never done a PostgreSQL migration at all. I've just been bumping nixpkgs versions and everything has worked until now. All settings, realms, etc. have worked just fine all along.

Which PostgreSQL package are you using? Because if you use "pkgs.postgresql" and didn't set your stateVersion you are not following the manuals as you need to follow the release notes for every release. This leads to a nonupgraded database but an upgraded database server and therefore an empty database
