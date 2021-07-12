From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flask-appbuilder crashes on initialisation
Date: Mon, 12 Jul 2021 10:46:52 +0000
Message-ID: <129557.c878174403@nixpkgs.nixlore.dev>
In-Reply-To: <129557@nixpkgs.nixlore.dev>
References: <129557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129557#issuecomment-878174403
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem is resolved by using flask-appbulder from unstable (upgraded to 3.3.1, this commit: https://github.com/NixOS/nixpkgs/commit/a3510b8eb61e47b4162caef64b84c0bba9c19e51)
However it seems to still cause another issue when trying to run the server due to conflicting sqlalchemy version 
https://github.com/dpgaspar/Flask-AppBuilder/issues/1648
