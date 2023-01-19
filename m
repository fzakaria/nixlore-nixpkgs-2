From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: use dummy store for XML conversion
Date: Thu, 19 Jan 2023 21:24:56 +0000
Message-ID: <211648.c1397628506@nixpkgs.nixlore.dev>
In-Reply-To: <211648@nixpkgs.nixlore.dev>
References: <211648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211648#issuecomment-1397628506
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> removing optionsXML is probably going to cause some disruption

Well, not for home-manager since it's using NMD which has its own optionsXML. (Hence the need for this duplicate PR)
