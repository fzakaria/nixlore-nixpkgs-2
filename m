From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform.withPlugins: load providers from libexec
Date: Wed, 19 Jan 2022 10:37:53 +0000
Message-ID: <155477.c1016303604@nixpkgs.nixlore.dev>
In-Reply-To: <155477@nixpkgs.nixlore.dev>
References: <155477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155477#issuecomment-1016303604
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was my plan all along. Usually, I move things once the design is stable and am happy to promote it fully.

## Things left to do

* [x] release note
* [x] convert teleport to mkProvider
* [x] convert or remove the gandi provider
* [x] convert or remove the vpsadmin provider

## Random notes

I noticed that the gandi provider uses "github/go-gandi/gandi" [as its source](https://github.com/go-gandi/terraform-provider-gandi#using-the-provider). Is terraform treating github specially?
