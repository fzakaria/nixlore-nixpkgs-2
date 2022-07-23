From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/k3s: add multi-node test, test basic flannel networking
Date: Sat, 23 Jul 2022 22:54:06 +0000
Message-ID: <182445.c1193199945@nixpkgs.nixlore.dev>
In-Reply-To: <182445@nixpkgs.nixlore.dev>
References: <182445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182445#issuecomment-1193199945
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've named the passthrough tests as just "single-node" and "multi-node", i.e.
> > 
> > ```
> > $ nix-build -A k3s.passthru.tests.single-node
> > $ nix-build -A k3s.passthru.tests.multi-node
> > ```
> > I think calling it like that should work!
> 
> I did try...
> 
> ![image](https://user-images.githubusercontent.com/5861043/180612838-dcc7a77f-3aee-4ac4-a2ac-01d4eb3ec6eb.png)
>  
> But does not seem to work. I'm using flakes.
> 
> > Including `k3s` in the name again seems redundant for the passthrough tests, so it seems fine to me to leave it out in this little bit of restructuring.
> 
> Yes, it is fine leaving k3s out.
> 
> Btw, `nb` is an alias such as `nix build .#`. Result does not change using `nix build .#` in the full form. (tested it)
> 
> @bryanasdev000 How did you test the tests here?


nix-build /path/to/test
