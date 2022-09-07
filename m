From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Wed, 07 Sep 2022 05:53:17 +0000
Message-ID: <187293.c1238937300@nixpkgs.nixlore.dev>
In-Reply-To: <187293@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#issuecomment-1238937300
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think duplicating upstream code is a good idea.

It isn't really duplicating code? It's a small shell script that always uses the portal, and it's not just for FHS envs, it's also for running under simple wrapper scripts or any other context.

It doesn't use any xdg-open code and makes the portal responsible for things 100% of the time.

I could make a small repo for it under github.com/LunNova and package it from github instead of including it inline.
