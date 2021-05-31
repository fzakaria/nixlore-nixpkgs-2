From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 09:30:54 +0000
Message-ID: <124887.c851358198@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851358198
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it doesn't block the channel if any of them fail
> 
> The channel will wait for them to _finish_, but I believe there's very low risk of this being noticeable. In the worst case we can change the approach (separate jobset).
> 
> 21.05 parity to this PR: I suggest that we simply add the platform into [jobset config](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-21.05-darwin#tabs-configuration). _I can do it myself trivially, but I want to wait a bit for feedback._

Isn't it too early for that? Also should probably involve the release manager.
