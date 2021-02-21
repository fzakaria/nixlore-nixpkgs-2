From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 21 Feb 2021 22:33:28 +0000
Message-ID: <100655.c782939993@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-782939993
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuigiPiucco do you want to make a PR to nixpkgs from your tree? i've been using it for multiple weeks now and it seems to work just fine (and the flight simulator issue was reproducible on non-nixos https://github.com/ValveSoftware/Proton/issues/4134#issuecomment-776231987). as @jbalme said, it would be nice to remove build-time dependencies on the graphics drivers (and thus the need for `programs.steam`) but that could be addressed in a later PR.
