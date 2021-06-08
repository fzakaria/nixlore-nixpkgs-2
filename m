From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.22.08 -> 6.24.00
Date: Tue, 08 Jun 2021 12:40:37 +0000
Message-ID: <125802.c856730820@nixpkgs.nixlore.dev>
In-Reply-To: <125802@nixpkgs.nixlore.dev>
References: <125802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125802#issuecomment-856730820
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl For your latest commit on "fix cmake package configuration file", that is only needed for darwin right? Because on NixOS the compilation was fine without that.

The error was in a dependent package https://github.com/NixOS/nixpkgs/runs/2771882203
