From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 18 Feb 2022 18:08:07 +0000
Message-ID: <102547.c1044943601@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1044943601
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please help check for any regressions that would be caused by #159546 . You can test the effects it would have on your config with this simple change: 
```nix
  services.pipewire = {
    wireplumber.enable = true;
    media-session.enable = false;
  }
```

For most people the change should not be noticeable but if you do encounter problems, please report them in that PR.
