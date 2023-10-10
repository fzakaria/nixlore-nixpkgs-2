From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: Enable mapserver
Date: Tue, 10 Oct 2023 23:13:30 +0000
Message-ID: <259303.c1756425149@nixpkgs.nixlore.dev>
In-Reply-To: <259303@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303#issuecomment-1756425149
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about following [QGIS Debain](https://github.com/qgis/QGIS/tree/master/debian) packaging and put everything what they in `*-server.install` files in to our server output ?

I suppose you mean `qgis-server-*.install`? While I'm not necessarily opposed, I do really question what problem we are solving by doing so. It seems like we are making maintenance work for ourselves for fairly little tangible benefit.
