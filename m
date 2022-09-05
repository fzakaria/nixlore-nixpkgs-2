From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Mon, 05 Sep 2022 13:30:26 +0000
Message-ID: <189762.c1237034160@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#issuecomment-1237034160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that it would be fine for topologic. My impression is that a lot of in-house solutions still relied on this version, and I thought packaging it separately would mean those users could use nix to install it. That would include using it for those things that are not packaged yet (including topologic which might not be easy to package).
> 
> As I understand it, a lot of the construction industry suffers immensely from a lack of reproducible builds and lack of technical know how, and I think nix can solve a lot of problems for them. So I was sort of hoping to use this as a little pilot example.
> 
> I dunno if that justifies making a separate version, and I'm perfectly fine with it not doing so in nixpkgs if it causes too many issues.

So it is just a hypothetical use case? nixpkgs tries to keep as little versions of software as possible to reduce maintenance burden of old and dated versions of software.

@amiloradovsky @gebner do you think we need this extra version?
