From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotNet: don't pin openssl_1_1
Date: Mon, 13 Feb 2023 15:45:30 +0000
Message-ID: <214843.c1428169789@nixpkgs.nixlore.dev>
In-Reply-To: <214843@nixpkgs.nixlore.dev>
References: <214843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214843#issuecomment-1428169789
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 214843` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package blacklisted:
> 3 packages failed to build:
> 48 packages built:
> BeatSaberModManager is already broken on master, baget and python-language-server are .NET core 3.1 packages (which is EOL upstream, but still used in nixpkgs). So I think .NET Core 3.1 requires OpenSSL 1.1, unless we can safely unpin it.

Yeah, I think there was some fix related to that, that's why we have it pinned. I guess this PR can be merged after https://github.com/NixOS/nixpkgs/issues/202572

Since .NET 3.1 is EOL and to be removed anyway
