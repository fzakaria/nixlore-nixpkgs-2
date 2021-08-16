From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Mon, 16 Aug 2021 18:15:16 +0000
Message-ID: <128154.c899717693@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-899717693
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was thinking about exactly the same thing.
> I'm checking how easy it would be to merge those reverse-proxy configurations.
> If you enable the flag then it just adds to your configuration instead of overwritting it.
> 
> I've added a discussion about it. [ngi-nix/summer-of-nix/discussions/42](https://github.com/ngi-nix/summer-of-nix/discussions/42)
> I couldn't find it anywhere else in the nixpkgs repo, but there might be some prior art on this.

I can't access this discussion. And I guess it is the same for any non-"summer-of-nix participant"...
I remember reading a couple of comments about the necessity of having an nginx configuration, and the fact that it could be added to `nixpkgs` (see threads mentionned in https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-897862585, and https://discourse.nixos.org/t/cryptpad-is-this-a-bug-or-must-i-configure-something/9100/4).

Eventually, I will have time to check and clean the configuration I have...
You might be able to find very similar configurations through one of the links I mentionned here; After all, this is where I copied the configuration I am currently using ^^
