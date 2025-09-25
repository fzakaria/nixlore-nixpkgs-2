From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: WinApps
Date: Thu, 25 Sep 2025 05:35:38 +0000
Message-ID: <226025.c3332217320@nixpkgs.nixlore.dev>
In-Reply-To: <226025@nixpkgs.nixlore.dev>
References: <226025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226025#issuecomment-3332217320
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, the main issue is that we don‘t have a versioning scheme and since winapps more or less updates automatically, we just push important fixes from time to time. 

The Nix package exist already, but having to manually decide to update the package (which could be quite frequently) would be very annoying.

We could do autoupdates via CI, but those would have to filter some changes out (we don‘t want to update a package if only the docs change) and I don‘t know whether nixpkgs condones automatically opening PRs.
