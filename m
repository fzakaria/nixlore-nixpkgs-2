From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godu: init at 1.3.0
Date: Wed, 02 Sep 2020 06:19:32 +0000
Message-ID: <96282.r480513462@nixpkgs.nixlore.dev>
In-Reply-To: <96282@nixpkgs.nixlore.dev>
References: <96282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96282#pullrequestreview-480513462
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for making the suggested changes! LGTM.

Result of `nixpkgs-review pr 96282` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- godu

I made some small changes:

* Since pretty much all platforms were enabled, removed `platforms` to enable the platforms supported by Go.
* Enabled tests, since they just work.
* Shortened the description.
* Cleaned up the commit message a bit.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
