From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Mon, 02 Nov 2020 19:47:31 +0000
Message-ID: <101297.c720686928@nixpkgs.nixlore.dev>
In-Reply-To: <101297@nixpkgs.nixlore.dev>
References: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297#issuecomment-720686928
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `xdg-desktop-portal` in PATH either. Please see the instructions in #84233 that describe how to properly enable the scenario (which runs `xdg-desktop-portal` as a user service), and then maybe open a different issue.

So far this issue doesn't repro, even after removing the debugging stuff. I don't know if it was a point-in-time issue, if I had some outer space rays hit my RAM or what. I'm going to go ahead and close this.
