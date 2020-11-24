From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wine update
Date: Tue, 24 Nov 2020 11:42:32 +0000
Message-ID: <104719.c732887511@nixpkgs.nixlore.dev>
In-Reply-To: <104719@nixpkgs.nixlore.dev>
References: <104719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104719#issuecomment-732887511
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters it why I ask for advice.  Is not a custom patches, just cherry-picks form master  of wine and wine-staging respectively. Both fix  msvcrt.dll.so (stack overflow/segfault around win's GetLocale, and cosh in math library). If it a good idea -- I push additional commit, if not -- let wait @dasJ review and merge.
