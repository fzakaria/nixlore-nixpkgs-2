From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-22
Date: Mon, 14 Mar 2022 14:47:36 +0000
Message-ID: <161366.c1066891939@nixpkgs.nixlore.dev>
In-Reply-To: <161366@nixpkgs.nixlore.dev>
References: <161366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1066891939
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you using pipewire+wireplumber?

No, pulseaudioFull:

```
  43   │     pulseaudio = {
  44   │       enable = true;
  45   │       package = pkgs.pulseaudioFull;
  46   │       support32Bit = true;
  47   │     };
```
