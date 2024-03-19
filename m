From: "discapes" <discapes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-Run should not depend on Steam
Date: Tue, 19 Mar 2024 17:49:49 +0000
Message-ID: <232640.c2007795346@nixpkgs.nixlore.dev>
In-Reply-To: <232640@nixpkgs.nixlore.dev>
References: <232640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232640#issuecomment-2007795346
X-GitHub-Login: discapes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's available as steamPackages.steam-fhsenv-without-steam.run

Another great option is to use flatpak, for example:

```
flatpak run --filesystem=home org.freedesktop.Platform -c ~/Downloads/proprietaryapp.run
```

I'm pretty sure they both use the same container tech (bubblewrap) anyway.
