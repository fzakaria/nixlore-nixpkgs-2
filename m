From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli{-unstable}: move to `-bin`
Date: Thu, 10 Jun 2021 19:03:48 +0000
Message-ID: <126363.c858923992@nixpkgs.nixlore.dev>
In-Reply-To: <126363@nixpkgs.nixlore.dev>
References: <126363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126363#issuecomment-858923992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also this should be tracked through meta ideally to avoid many unnecessary renames and throws for people.
> 
> how would that work?

We would need to add a new attribute (maybe ``meta.binary = true``?) which would work similar meta.allowAliases or unfree licenses in blocking the installation of binary distributed packages.
