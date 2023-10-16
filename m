From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Mon, 16 Oct 2023 06:35:51 +0000
Message-ID: <260915.c1763819364@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1763819364
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see much value in aligning with Microsoft naming conventions, when that would mean a pointless breaking change in nixpkgs.

That means we should leave the no-postfix package names (ie. `dotnet-sdk`) to point to the latest LTS version like we already do.

We can then add new aliases without breaking changes:

- `-preview` as you suggest
- `-sts` (for Standard Term Support) to the latest STS package

We can also add the `-lts` alias now that I think about it, just don't change the no-alias names.
