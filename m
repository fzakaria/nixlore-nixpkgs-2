From: "LEv145" <LEv145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with rtkit daemon
Date: Wed, 08 Jun 2022 10:52:43 +0000
Message-ID: <176800.c1149763333@nixpkgs.nixlore.dev>
In-Reply-To: <176800@nixpkgs.nixlore.dev>
References: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800#issuecomment-1149763333
X-GitHub-Login: LEv145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Take a look at https://gitlab.com/khumba/nvd for that.

OK, thanks, I'll take a look

> You are using security.rtkit.enable = true; in your config ? Also, you are using Pulseaudio or Pipewire?

I use pulseaudio:
```nix
sound.enable = true;
hardware.pulseaudio.enable = true;
```
