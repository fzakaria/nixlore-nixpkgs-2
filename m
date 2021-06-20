From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Sun, 20 Jun 2021 10:23:29 +0000
Message-ID: <126247.c864531782@nixpkgs.nixlore.dev>
In-Reply-To: <126247@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#issuecomment-864531782
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nothing but `services.spotifyd.enable = true`, I get:

```
...
building Nix...
building the system configuration...
error:
Failed assertions:
- Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead.
(use '--show-trace' to show detailed location information)
```
