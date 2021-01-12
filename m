From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove ufraw and the gimp plugin
Date: Tue, 12 Jan 2021 17:27:46 +0000
Message-ID: <108993.c758815864@nixpkgs.nixlore.dev>
In-Reply-To: <108993@nixpkgs.nixlore.dev>
References: <108993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108993#issuecomment-758815864
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could get rid of the segmentation fault by applying the archlinux patch: https://github.com/asbachb/nixpkgs/tree/bugfix/nufraw

`nufraw-batch` now does not crash with an segfault but it creates just black images.
