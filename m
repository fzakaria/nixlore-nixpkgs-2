From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: katana
Date: Fri, 15 Sep 2023 08:14:25 +0000
Message-ID: <255050.c1720865457@nixpkgs.nixlore.dev>
In-Reply-To: <255050@nixpkgs.nixlore.dev>
References: <255050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255050#issuecomment-1720865457
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thenbe thank you for your bugreport,

we need cgo because a dependency needs cgo

https://github.com/smacker/go-tree-sitter/blob/master/javascript/binding.go
