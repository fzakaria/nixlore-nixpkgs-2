From: "ryanbooker" <ryanbooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Thu, 02 Mar 2023 13:41:28 +0000
Message-ID: <179701.c1451883669@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1451883669
X-GitHub-Login: ryanbooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `direnv` enabled via `home-manager` on my Mac. When it triggers a build for an environment in a directory that has a `shell.nix` a log message is output indicating that there is a builder ready to do `aarch64-linux` builds. I think that really means `nix-shell` sees the builder…

The log message(s) look like this:
```
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
([aarch64-linux], 4, [], [])
```
So that makes me think nix knows about the builder.
