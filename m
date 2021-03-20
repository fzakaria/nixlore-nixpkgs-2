From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Sat, 20 Mar 2021 15:33:48 +0000
Message-ID: <115729.c803380837@nixpkgs.nixlore.dev>
In-Reply-To: <115729@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#issuecomment-803380837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add pythonImportsCheck to cmigemo? Looks like pytest already tests this

It wouldn't hurt because checkInputs has some extra packages most likely which are not available in the final environment.
