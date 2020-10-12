From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions to replace grahamofborg-eval
Date: Mon, 12 Oct 2020 10:10:37 +0000
Message-ID: <99722.c707024968@nixpkgs.nixlore.dev>
In-Reply-To: <99722@nixpkgs.nixlore.dev>
References: <99722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99722#issuecomment-707024968
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at those graphs evaluations can take 15GB, while github actions runners have 7GB of memory.

I see a couple of ways out though:

- we could use swap since it's SSD
- it's on github roadmap to be able to pick machine size
- we could evaluate parts of nixpkgs/NixOS in different jobs
