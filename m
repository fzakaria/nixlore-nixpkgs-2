From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Tk: fix build with clang 16
Date: Sat, 16 Sep 2023 12:30:39 +0000
Message-ID: <253730.c1722220317@nixpkgs.nixlore.dev>
In-Reply-To: <253730@nixpkgs.nixlore.dev>
References: <253730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253730#issuecomment-1722220317
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More changes have been proposed upstream:
> 
> * [jpeg: more fixes for clang 16 eserte/perl-tk#94](https://github.com/eserte/perl-tk/pull/94)

Once those are merged, I assume the nixpkgs changes can be dropped. However, I wonder if nixpkgs should be using the nixpkgs libjpeg instead of the vendored one.
