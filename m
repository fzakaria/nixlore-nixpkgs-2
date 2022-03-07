From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome/chromium doesn't launch correctly and breaks other running programs
Date: Mon, 07 Mar 2022 15:48:25 +0000
Message-ID: <162499.c1060832461@nixpkgs.nixlore.dev>
In-Reply-To: <162499@nixpkgs.nixlore.dev>
References: <162499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162499#issuecomment-1060832461
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No problem, you can always ping me (it's even useful for me to know about these issues).

Thanks. I'm just on normal linux kernel and my pipewire config is pretty standard off the wiki

```
{ ... }:
{
  # rtkit is optional but recommended
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
```

I can try swap back to normal pulse at some point and see how it goes

---

since there's a couple mentions of pipewire pulse I'll poke the pipewire meta thread #102547
