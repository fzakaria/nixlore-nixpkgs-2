From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotp: init at 1.1.0
Date: Fri, 11 Nov 2022 23:01:42 +0000
Message-ID: <200434.c1312252449@nixpkgs.nixlore.dev>
In-Reply-To: <200434@nixpkgs.nixlore.dev>
References: <200434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200434#issuecomment-1312252449
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should I use `nixfmt` instead

No, don't use that. There are no specific guidelines on how to format Nix code for Nixpkgs (well, at least that I know of), just try to mimic what's already there. If you need a formatter you can use `nixpkgs-fmt`, but it's not "official" per se. 

There's also an [RFC](https://github.com/NixOS/rfcs/pull/101) about that if you are interested.
