From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.home-assistant: allow extending the DeviceAllow-list
Date: Fri, 21 Jul 2023 22:55:34 +0000
Message-ID: <244726.c1646319991@nixpkgs.nixlore.dev>
In-Reply-To: <244726@nixpkgs.nixlore.dev>
References: <244726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244726#issuecomment-1646319991
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't be necessary to change anything in nixpkgs to allow this. You can already add additional devices by setting

```nix
systemd.services.home-assistant.serviceConfig.DeviceAllow = ["/dev/gpiochip0"];
```
