From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{11,12,13,14}: disable JavaFX by default
Date: Thu, 01 Dec 2022 23:10:44 +0000
Message-ID: <203958.c1334564943@nixpkgs.nixlore.dev>
In-Reply-To: <203958@nixpkgs.nixlore.dev>
References: <203958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203958#issuecomment-1334564943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would break `bisq-desktop`, which uses JavaFX on openjdk11 and I could not get it to work with either openjdk17 or openjdk19.

FYI this will be broken after marking python27 unmaintained.
