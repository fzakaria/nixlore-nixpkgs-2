From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify nixos version suffixes across flake and non-flake builds to demonstrate flakes
Date: Sun, 25 Oct 2020 07:02:23 +0000
Message-ID: <101622.c716103773@nixpkgs.nixlore.dev>
In-Reply-To: <101622@nixpkgs.nixlore.dev>
References: <101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101622#issuecomment-716103773
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because the flake input passes more version information to the nixos innards, versus when nixos-rebuild is using nixpkgs from the URL, it just gets a tarball that lacks the additional information. I think the easiest thing to do here is just override the version suffix in the flake, for the sake of the example.
