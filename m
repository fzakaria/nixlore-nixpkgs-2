From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform.withPlugins: load providers from libexec
Date: Wed, 19 Jan 2022 19:05:26 +0000
Message-ID: <155477.c1016778286@nixpkgs.nixlore.dev>
In-Reply-To: <155477@nixpkgs.nixlore.dev>
References: <155477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155477#issuecomment-1016778286
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gandi` done in #155693

> I noticed that the gandi provider uses "github/go-gandi/gandi" as its source. Is terraform treating github specially?

I think it's a mistake. AFAIK there isn't any special handling like this for github and a registry needs to provide API, etc not just a repo.
