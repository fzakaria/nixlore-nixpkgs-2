From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: 3.11.0 -> 3.12.0
Date: Tue, 05 Apr 2022 15:07:08 +0000
Message-ID: <167353.c1088836948@nixpkgs.nixlore.dev>
In-Reply-To: <167353@nixpkgs.nixlore.dev>
References: <167353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167353#issuecomment-1088836948
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The thing why they're bundled is that we cannot update only one of them, they must come in bundle. Why they're not in the same build setup is an unfortunate decision made by Prisma ages ago...

I was referring to the location of package at nixpkgs. In nixpkgs, at top level, package `prisma` does not exist.
![image](https://user-images.githubusercontent.com/5861043/161788952-a3b74fe5-73c0-4742-97f8-a9216b93fdd6.png)

Which makes the commit message wrong. And as two packages are being updated, there should be two commit messages. One for `nodePackages.prisma` and another for `prisma-engines`.

Sorry about the inconvenience here just following the guidelines.
