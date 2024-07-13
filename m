From: "dwilliam62" <dwilliam62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Sat, 13 Jul 2024 06:46:54 +0000
Message-ID: <253751.c2226798010@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-2226798010
X-GitHub-Login: dwilliam62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another report of this error with more details.  Problem is with meson  It has distuils as a dependency 
  That has been removed from Python v3.12  (nice)    Have to wait for updated meson or add 'setuputils' in python. 
   
https://github.com/NixOS/nixpkgs/issues/253751
