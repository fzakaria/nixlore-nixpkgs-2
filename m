From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Sat, 01 May 2021 07:39:25 +0000
Message-ID: <121356.r649736585@nixpkgs.nixlore.dev>
In-Reply-To: <121356@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#pullrequestreview-649736585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use `makeFlags = [ "DISTRO=NixOS" ]` to at least not have the homepage show "postmarketOS".
