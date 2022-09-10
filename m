From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Sat, 10 Sep 2022 23:07:31 +0000
Message-ID: <187359.c1242817557@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1242817557
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe you need to wrap the throw in parenthesis @IvarWithoutBones (I did the same in https://github.com/NixOS/nixpkgs/pull/183385)

Ah, I wasn't aware `throw` returns a string. Done :+1:
