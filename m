From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 10:22:07 +0000
Message-ID: <119731.c821968923@nixpkgs.nixlore.dev>
In-Reply-To: <119731@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#issuecomment-821968923
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `ofborg` eval doesn't check `passthru`
> 
> we should definitely double-check that

It does run it for packages it builds, see for example https://github.com/NixOS/nixpkgs/pull/119781 . That seems sufficient to me, WDYT?
