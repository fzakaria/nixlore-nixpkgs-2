From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Mon, 17 Aug 2020 20:55:43 +0000
Message-ID: <94022.c675110249@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#issuecomment-675110249
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note the packet hostnames are only suggested, and probably are not intended to be used as FQDNs anyways: `fra2-x1.small.x86-01`. I doubt `small.x86-01` is meant as the domain part.
