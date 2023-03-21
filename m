From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 19:06:50 +0000
Message-ID: <221547.c1478441849@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1478441849
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as SDK-switching goes, I think we've made a basic effort in the past and it proved to be more complicated than expected. AFAIU code built under the two SDKs doesn't always play together nicely. There will come a point when we have to switch all of x86_64 darwin to the new SDK though.
