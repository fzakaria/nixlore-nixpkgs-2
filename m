From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch broken on latest unstable
Date: Tue, 12 Jan 2021 14:33:20 +0000
Message-ID: <109092.c758695785@nixpkgs.nixlore.dev>
In-Reply-To: <109092@nixpkgs.nixlore.dev>
References: <109092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109092#issuecomment-758695785
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor note:

> ```yaml
> # a list of nixpkgs attributes affected by the problem
> attribute: 
> # a list of nixos modules affected by the problem
> module: notmuch
> ```

should have been

> ```yaml
> # a list of nixpkgs attributes affected by the problem
> attribute: notmuch
> # a list of nixos modules affected by the problem
> module: 
> ```

Because notmuch is a package, not a NixOS module. :)
