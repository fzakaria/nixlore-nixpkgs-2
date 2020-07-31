From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam library or any of the html windows shows a black screen
Date: Fri, 31 Jul 2020 05:55:05 +0000
Message-ID: <94282.c666941657@nixpkgs.nixlore.dev>
In-Reply-To: <94282@nixpkgs.nixlore.dev>
References: <94282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94282#issuecomment-666941657
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

woops didn't know that the nixos channel was unset for my user, running
```
nix-env -e steam        # Remove stable version
sudo nix-env -i steam   # Install unstable version
```
fixes the issue!
