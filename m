From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Tue, 10 Nov 2020 04:54:21 +0000
Message-ID: <102632.c724450142@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-724450142
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs, ... }: {
  nix.sandboxPaths = ["/bin/sh=${pkgs.busybox-sandbox-shell}/bin/busybox"];
}
```

This could help you if you use my fork branch and accidentally override your nix.conf's default sandbox path and break your system building process.
