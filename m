From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.13.13 -> 0.13.15
Date: Fri, 12 Nov 2021 14:10:37 +0000
Message-ID: <145080.c967145799@nixpkgs.nixlore.dev>
In-Reply-To: <145080@nixpkgs.nixlore.dev>
References: <145080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145080#issuecomment-967145799
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, this derivation is missing `meta.platforms`.
> 
> Is it necessary to explicitly set this? When I browse the repo there are a lot of packages that do not have `meta.platforms`.

Not necessary, but I think it is good to have `meta.platforms` set.
