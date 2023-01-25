From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overrides configuration.nix with weird XML 404 garbage
Date: Wed, 25 Jan 2023 15:23:23 +0000
Message-ID: <212614.c1403790061@nixpkgs.nixlore.dev>
In-Reply-To: <212614@nixpkgs.nixlore.dev>
References: <212614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212614#issuecomment-1403790061
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it fixed by running:

```
nixos-rebuild -I nixpkgs=/etc/nixpkgs switch
```

After that, the system was updated properly and I was able to continue using `nixos-rebuild switch` as before.

I don't really know why the original issue happened and why this solved. Perhaps this issue can be closed but I'll leave it open in case someone wants to check if there was an actual bug somewhere in nixpkgs.
