From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neochat: init at 1.0
Date: Thu, 24 Dec 2020 08:05:33 +0000
Message-ID: <107496.c750797820@nixpkgs.nixlore.dev>
In-Reply-To: <107496@nixpkgs.nixlore.dev>
References: <107496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107496#issuecomment-750797820
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated it to use mkDerivation. I originally used the one from stdenv copying spectral's derivation, I don't think it makes much of a difference. FWIW everything works-ish. The icons are a known issue upstream https://invent.kde.org/network/neochat/-/issues/135

The QT_PLUGIN _PATH situation seems to be a known issue with QT packaging and will be resolved by the time this hits nixpkgs-unstable.

I also copied all the old dependencies, I didn't rigorously test to make sure they were all needed.
