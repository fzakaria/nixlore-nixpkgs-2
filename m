From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Wed, 01 Sep 2021 05:37:37 +0000
Message-ID: <127519.c909909102@nixpkgs.nixlore.dev>
In-Reply-To: <127519@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#issuecomment-909909102
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can merge this go make `go_1_17` available but with of the go module and platform changes in this version I don't want to allow use of `buildGo117{Module,Package}` in nixpkgs for now.

@NixOS/golang  Are we okay with that and the comment I've added in `all-packages.nix`?
