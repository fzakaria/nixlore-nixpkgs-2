From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build vaultwarden: "it requires rustc 1.57 or newer"
Date: Tue, 16 Nov 2021 07:38:07 +0000
Message-ID: <146215.c969963453@nixpkgs.nixlore.dev>
In-Reply-To: <146215@nixpkgs.nixlore.dev>
References: <146215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146215#issuecomment-969963453
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last successful build in https://hydra.nixos.org/log/bgpvfmakwzwafkrcw8l4jfmzb19ydhxj-vaultwarden-1.23.0.drv, I see

```
warning: `rust-version` is not supported on this version of Cargo and will be ignored
```

followed by a build that worked perfectly fine?

Edit: oh, I see, things were building earlier because vaultwarden/default.nix has `RUSTC_BOOTSTRAP = 1;`.
