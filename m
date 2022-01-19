From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Wed, 19 Jan 2022 21:19:13 +0000
Message-ID: <155149.c1016877538@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#issuecomment-1016877538
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to test a service locally ? I could not figure out a way to make a nixos-rebuild from the local nixpkgs. Internet search has not answered this question, too.

I usually use `nixos-rebuild switch -I nixpkgs=/home/user/nixpkgs` to build against my local checkout of nixpkgs.
