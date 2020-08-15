From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Sat, 15 Aug 2020 22:06:31 +0000
Message-ID: <95425.c674451762@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-674451762
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agh, I'm a bit disappointed because I was having the same issue with libeatmydata and this was filed merely an hour before I searched for it! 
Just in case this comes of use to you, I had found this similar-ish issue from the past: https://github.com/NixOS/nixpkgs/issues/94315. Maybe this will be of help to you. The thing I got from it is that running multiple versions of nixpkgs can introduce impurities, and manifest like this, which I definitely do.
