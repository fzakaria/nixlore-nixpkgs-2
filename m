From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mokutil: init at 0.5.0
Date: Thu, 10 Mar 2022 16:36:43 +0000
Message-ID: <163434.c1064265376@nixpkgs.nixlore.dev>
In-Reply-To: <163434@nixpkgs.nixlore.dev>
References: <163434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163434#issuecomment-1064265376
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also this works for all platforms, right?

~~It should build for all platforms, but likely only useful on UEFI platforms, on which user can control MoKs.~~
It depends on efivar, which only works on linux platform.
