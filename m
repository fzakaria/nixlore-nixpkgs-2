From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Sun, 27 Nov 2022 13:39:57 +0000
Message-ID: <202698.c1328249333@nixpkgs.nixlore.dev>
In-Reply-To: <202698@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#issuecomment-1328249333
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to provide a default value for `-viewdir`, then something like

```
wrapProgram "$out/bin/honk" --add-flags "-viewdir $out/share/honk/views"
```

would be the way to go. However, I wonder if we really need/want to do this, or if this should be the responsibility of the NixOS module we will eventually want to add.
