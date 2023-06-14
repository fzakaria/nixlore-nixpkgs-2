From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.4 is out and update.sh is malfunctioning
Date: Wed, 14 Jun 2023 12:12:20 +0000
Message-ID: <237717.c1591074074@nixpkgs.nixlore.dev>
In-Reply-To: <237717@nixpkgs.nixlore.dev>
References: <237717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237717#issuecomment-1591074074
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you try 
```
nix-shell -p oil
oil --version
```
I've just run the script on darwin on the latest unstable, and it runs fine
https://github.com/NixOS/nixpkgs/pull/237740
I'm thinking this could be an oil version problem. If it is, I can think of something.
