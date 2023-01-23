From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant fails to build on NixOS x86_64
Date: Mon, 23 Jan 2023 20:07:43 +0000
Message-ID: <211153.c1400910007@nixpkgs.nixlore.dev>
In-Reply-To: <211153@nixpkgs.nixlore.dev>
References: <211153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211153#issuecomment-1400910007
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is interesting, I just checked out 1b1f50645af that just passed all the tests and could become the next unstable: https://hydra.nixos.org/build/206740134

And... I've been tracking https://nixpk.gs/pr-tracker.html?pr=211323 which isn't on master yet...

However, I just managed to build vagrant on this commit. I didn't even build it. I got it cached from the cache so it's been built by hydra.

```
copying path '/nix/store/agd24wrbpbrkk5dnwdibzay5cfsxm4dj-vagrant-2.2.19' from 'https://cache.nixos.org'...
/nix/store/agd24wrbpbrkk5dnwdibzay5cfsxm4dj-vagrant-2.2.19
```

So I guess this could be considered fixed? I'm not sure *what* fixed it though.
