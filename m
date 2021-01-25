From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: Enable libxkbregistry
Date: Mon, 25 Jan 2021 15:43:16 +0000
Message-ID: <110773.c766906554@nixpkgs.nixlore.dev>
In-Reply-To: <110773@nixpkgs.nixlore.dev>
References: <110773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110773#issuecomment-766906554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Do you know how much it adds in terms of closure size?

-----

> Debian packages it as libxkbcommon-doc, libxkbregistry-dev and libxkbregistry0.

Debian benefits from the fact that it uses FHS so, for them, splitting a package is just moving files around. For us, it requires mucking around with the project’s build system.

I want to make it easier for Meson projects to create subprojects that can be installed separately but did not get to it yet.
