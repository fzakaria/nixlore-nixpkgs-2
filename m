From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two CoreFoundations lead to redefinition errors
Date: Mon, 12 Sep 2022 19:12:50 +0000
Message-ID: <189687.c1244195292@nixpkgs.nixlore.dev>
In-Reply-To: <189687@nixpkgs.nixlore.dev>
References: <189687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189687#issuecomment-1244195292
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if [this conditional](https://github.com/NixOS/nixpkgs/blob/316a741ff35903ebda6ee1649108b467dc263d60/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L75) is trying to fix the same root problem? This is coming from #189977.
