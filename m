From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Replace transfig with fig2dev
Date: Tue, 15 Feb 2022 23:47:10 +0000
Message-ID: <156420.c1040913339@nixpkgs.nixlore.dev>
In-Reply-To: <156420@nixpkgs.nixlore.dev>
References: <156420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156420#issuecomment-1040913339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused, transfig = fig2dev in aliases.nix works differently from in all-packages.nix?
> How should I move transfig = fig2dev to aliases.nix properly? @SuperSandro2000

Yes, aliases.nix should not be used in nixpkgs but are still available for end users.
