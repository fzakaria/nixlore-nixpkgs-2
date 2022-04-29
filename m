From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Fri, 29 Apr 2022 10:31:39 +0000
Message-ID: <170874.c1113154613@nixpkgs.nixlore.dev>
In-Reply-To: <170874@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#issuecomment-1113154613
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`format` is a default hardening setting in Nixpkgs\*, to disable it use
```nix
hardeningDisable = [ "format" ];
```

\*Check `6.9.1. Hardening flags enabled by default` in the Nixpkgs manual.
