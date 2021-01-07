From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 07:58:02 +0000
Message-ID: <108602.c755951787@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755951787
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```term
$ nix why-depends --derivation /nix/store/krcyfhayl0b9r8ilvhz55bg9wc8g3w9a-unit-home-assistant.service.drv /nix/store/iysbhf7fh7jhdpi34qyacck5x79zd34f-python3.8-keyring-21.5.0.drv
/nix/store/krcyfhayl0b9r8ilvhz55bg9wc8g3w9a-unit-home-assistant.service.drv
└───/: …-4.8.drv",["out"]),("/nix/store/ydn05m1q9i58jgzk950fk6m3z5fhpkv7-homeassistant-2021.1.0.drv",["o…
    → /nix/store/ydn05m1q9i58jgzk950fk6m3z5fhpkv7-homeassistant-2021.1.0.drv
    └───/: ….7.0.drv",["out"]),("/nix/store/jx62hf0rlplq2gp9ksri3xnsdlapvqff-python3.8-gtts-2.2.1.drv",["out…
        → /nix/store/jx62hf0rlplq2gp9ksri3xnsdlapvqff-python3.8-gtts-2.2.1.drv
        └───/: ….1.4.drv",["out"]),("/nix/store/pv0drdv9n60y8l6qkqlskmvydac31xmi-python3.8-twine-3.2.0.drv",["ou…
            → /nix/store/pv0drdv9n60y8l6qkqlskmvydac31xmi-python3.8-twine-3.2.0.drv
            └───/: ….6.1.drv",["out"]),("/nix/store/iysbhf7fh7jhdpi34qyacck5x79zd34f-python3.8-keyring-21.5.0.drv",[…
                → /nix/store/iysbhf7fh7jhdpi34qyacck5x79zd34f-python3.8-keyring-21.5.0.drv
```
