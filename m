From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-discord: 3.1.0 -> 3.1.1
Date: Mon, 21 Nov 2022 13:54:42 +0000
Message-ID: <201512.c1322102620@nixpkgs.nixlore.dev>
In-Reply-To: <201512@nixpkgs.nixlore.dev>
References: <201512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201512#issuecomment-1322102620
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Winter (2022-11-21 14:45:30)
> is there a reason you have it marked as only supporting Linux? Looks
> like that may be a bit too restrictive, since it's just a Node
> application. (If there's no Linux-specific code, which I'm 99.9% sure
> about, I think this would be better set to `nodejs.meta.platforms`.)

The package has some native dependencies such as sqlite and now the Rust
Matrix cryptographic library. I'm not sure whether those build on other
platforms. Opening the build for more platforms seems reasonable, but I
would not be able to test those myself.
