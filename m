From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Fri, 18 Nov 2022 00:44:05 +0000
Message-ID: <200830.c1319403298@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1319403298
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And what about something like
```
readelf -d /nix/store/6pzl0ws9jhn09cvg86fakqqglyaivxi0-xrootd-5.5.0/{bin,lib}/* | grep RPATH
```
?
