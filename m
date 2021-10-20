From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Wed, 20 Oct 2021 20:46:38 +0000
Message-ID: <140513.c948023942@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-948023942
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry again I don't have new ideas currently, if you still perfer Pantheon, maybe just don't use their greeter for now.
> 
> ```nix
> services.xserver.displayManager.lightdm.greeters.pantheon.enable = false;
> ```

That definitely bypasses the issue for me and does point to something being funky with the greeter. Why, though, I have no idea. Thanks for your time and the workaround.

Again, I'm happy to spend time debugging if I can be helped out with how to go about that (haven't the most experience debugging programs written in C/Vala, but more than happy to learn). Or if this is outside your experience, I'm happy to reach out to one of the maintainers of https://github.com/elementary/greeter/ if that's an appropriate thing to do.
