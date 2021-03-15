From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 15 Mar 2021 15:54:04 +0000
Message-ID: <102547.c799531549@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-799531549
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine with whats below doesn't change anything
```
   config.pipewire = {
      context.properties = {
        "link.max.buffers" = 16;
        "core.daemon" = true;
        "core.name" = "pipewire-0";
        "default.clock.rate" = 96000;
        "default.clock.quantum" = 128;
        "default.clock.min-quantum" = 128;
        "default.clock.max-quantum" = 128;
      };
    };
