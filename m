From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 22:04:51 +0000
Message-ID: <113230.c779468085@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-779468085
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error as ofborg when sandboxing is enabled:
```
building
no Makefile, doing nothing
./make.bash: line 165: /nix/store/13x2ia597vbb3r2s9i1izjy34bl8kl12-go-bootstrap/share/go/bin/go: No such file or directory
Building Go cmd/dist using /nix/store/13x2ia597vbb3r2s9i1izjy34bl8kl12-go-bootstrap/share/go. ()
./make.bash: line 181: /nix/store/13x2ia597vbb3r2s9i1izjy34bl8kl12-go-bootstrap/share/go/bin/go: No such file or directory
builder for '/nix/store/3sg6r8655knadr04jnckl49p5cigrfdq-go-1.15.8.drv' failed with exit code 127
```
