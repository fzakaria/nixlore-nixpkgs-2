From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certipy: fix build with pyasn1 0.5.0
Date: Mon, 15 May 2023 15:07:55 +0000
Message-ID: <231903.c1548047653@nixpkgs.nixlore.dev>
In-Reply-To: <231903@nixpkgs.nixlore.dev>
References: <231903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231903#issuecomment-1548047653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6 packages failed to build:
> * privacyidea
> * privacyidea.dist

~~@Ma27 sorry to inform you, that privacyidea fails to build, again~~ the results were outdated, sorry about the noise.

> python310Packages.jupyterhub-ldapauthenticator
> python310Packages.jupyterhub-ldapauthenticator.dist
> python311Packages.jupyterhub-ldapauthenticator
> python311Packages.jupyterhub-ldapauthenticator.dist

python310Packages.jupyterhub does not build because of sqlalchemy, so we can ignore that one.

``sqlalchemy.exc.ArgumentError: Column expression, FROM clause, or other columns clause element expected, got [1]. Did you mean to say select(1)?``
