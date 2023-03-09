From: "a-sebi" <a-sebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams-for-linux: JavaScript TypeError "properties of undefined (reading 'play')"
Date: Thu, 09 Mar 2023 00:17:57 +0000
Message-ID: <215593.c1461070155@nixpkgs.nixlore.dev>
In-Reply-To: <215593@nixpkgs.nixlore.dev>
References: <215593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215593#issuecomment-1461070155
X-GitHub-Login: a-sebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the best way to test PRs? Sorry, still fairly new to NixOS. I've tried building from a tarball with [this method](https://nix-tutorial.gitlabpages.inria.fr/nix-tutorial/first-package.html) but I'm getting an error as follows:
```
> unpacking sources
> variable $src or $srcs should point to the source
```

I also tried the method of using a tarball in my `configuration.nix` as per [here](https://dumpstack.io/1563582225_nixos_installing_software_from_pull_requests.html) but I got a different error about `attribute ‘currentSystem’ missing`.
