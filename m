From: "Bauke" <Bauke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metabase: Problem reading font data (can't send emails from dashboard)
Date: Wed, 21 Oct 2026 22:04:05 +0000
Message-ID: <215562.c6327556157@nixpkgs.nixlore.dev>
In-Reply-To: <215562@nixpkgs.nixlore.dev>
References: <215562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215562#issuecomment-6327556157
X-GitHub-Login: Bauke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone encountering this recently, the override has changed to `jre_headless`:

```nix
services.metabase.package = pkgs.metabase.override { jre_headless = pkgs.jdk21; };
```
