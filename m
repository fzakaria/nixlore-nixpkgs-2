From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Wed, 18 Oct 2023 15:29:57 +0000
Message-ID: <258701.c1768740124@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#issuecomment-1768740124
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed this one and created https://github.com/NixOS/nixpkgs/pull/261775 which does bunch of other things as well. 

Except for `DTC=dtc` removal the first patch is pretty much identical
- I've added another patch fixing QEMU test
- We can still use external `dtc` but it has to be a full path otherwise it fails horribly.

@jmbaur do you mind if I pick the 3 other patches to my branch and we continue there?
