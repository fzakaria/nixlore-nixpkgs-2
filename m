From: "jmercouris" <jmercouris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lisp-packages.nix: update Nyxt
Date: Thu, 28 Oct 2021 05:27:32 +0000
Message-ID: <131665.c953514245@nixpkgs.nixlore.dev>
In-Reply-To: <131665@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665#issuecomment-953514245
X-GitHub-Login: jmercouris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c can you please remind me how I would test my local nixpkgs checkout/modifications?

I have cloned NixOS/nixpkgs, and made some changes, I then try to do:

```
sudo nix-env -i nyxt -I nixpkgs=/the/path/to/my/checkout
```

but for some reason it always ends up `installing 'nyxt-2020-10-23'`...
