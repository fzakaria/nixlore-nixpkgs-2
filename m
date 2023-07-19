From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Wed, 19 Jul 2023 05:27:14 +0000
Message-ID: <242666.c1641436230@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1641436230
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because we don't use source SDKs in all cases in practice we can target macOS without nix from nixpkgs easily at the moment, by using `pkgsStatic`: #214611.

The source SDK ought to be able to do that too, but work needs to be done to make it possible.

> Is this a use case we want to support in nixpkgs, or something we should defer to external solutions such as https://github.com/DavidEGrayson/nixcrpkgs/?

Ideally, we should not need to defer to external projects. It seems like something we can support and should.
