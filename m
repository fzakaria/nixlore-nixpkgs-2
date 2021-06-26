From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 18:33:10 +0000
Message-ID: <125308.c869043880@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869043880
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deviant is this the correct way to use `wrapOBS`?

```nix
nixpkgs.overlays = [
  (self: super: {
    obs-studio = self.wrapOBS {
      plugins = with self.obs-studio-plugins; [ wlrobs ];
    };
  })
];
```
