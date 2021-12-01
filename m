From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribusUnstable not building
Date: Wed, 01 Dec 2021 12:50:21 +0000
Message-ID: <148139.c983609160@nixpkgs.nixlore.dev>
In-Reply-To: <148139@nixpkgs.nixlore.dev>
References: <148139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148139#issuecomment-983609160
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in 35d624300b259b5508eea97ed346599f38bcfee5. Unfortunately the backport came a bit close to the release, so you might need to wait a few days until it hits the `nixos-21.11` channel.

Edit: `nixos-21.11-small` already contains the fix.
