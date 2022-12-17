From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] qemu: add patches for CVE-2022-4172 & CVE-2022-4144
Date: Sat, 17 Dec 2022 23:57:17 +0000
Message-ID: <206544.c1356506729@nixpkgs.nixlore.dev>
In-Reply-To: <206544@nixpkgs.nixlore.dev>
References: <206544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206544#issuecomment-1356506729
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Curious. Are you able to build virtualbox on your machine without this PR?
> > 
> > 
> > Yes: `/nix/store/r9b1ssicy14ykj350yw4jr7lj1a4jc42-virtualbox-6.1.40`
> 
> Hm, this is cache substitution, let's do an actual cold rebuild.

Yes, it works modulo (but I guess this is ~unrelated):
```
error: derivation '/nix/store/x9fddsqk0nplb36h5njgzq5zy7pwmmc3-virtualbox-6.1.40.drv' may not be deterministic: output '/nix/store/r9b1ssicy14ykj350yw4jr7lj1a4jc42-virtualbox-6.1.40' differs
```
