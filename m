From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Mon, 11 Jan 2021 20:48:16 +0000
Message-ID: <108204.c758213808@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-758213808
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be interested in adding support for custom options (at least, a custom profile)?

I'm not particularly motivated to do that but I can see where a similar backwards compatible strategy as you implemented in #103813 would work here. Maybe I don't fully understand the use case -- wouldn't profiles in ~/.config/firejail or /etc/firejail work here? (I'll admit I haven't tested it.) Isn't that sufficient for all practical desktop use cases?
