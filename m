From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Thu, 01 Jun 2023 01:32:11 +0000
Message-ID: <101229.c1571192447@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1571192447
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh I'm mistaken - it looks like we're still encountering the same issue with the macOS runner on `macos-12`, and that both `macos-latest` and `macos-12` are still using `macos 12.6.5` anyway!

It seems the source of non-determinism in our macos builds must be coming from elsewhere. 

Apologies for the noise!
