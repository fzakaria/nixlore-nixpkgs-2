From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 18:21:52 +0000
Message-ID: <112147.c774726270@nixpkgs.nixlore.dev>
In-Reply-To: <112147@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#issuecomment-774726270
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a nightmarish review request :frowning_face: it involves the hashes in the updates.
It seems you're using a newer nix version, and its changed the hashes to
```
 sha256 = "sha256-4DMXQYH1/RjLhgrn55I7Vkk6+gGsR+OVmiwxVHUIyro=";
```

with the hash being in SRI format.
We should probably change this to 
```
hash = "sha256-4DMXQYH1/RjLhgrn55I7Vkk6+gGsR+OVmiwxVHUIyro=";
```
instead.

And I say this with full knowing that I did this to the pantheon tree (a while ago) and now need to fix it :grin:
