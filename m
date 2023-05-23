From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Tue, 23 May 2023 07:05:01 +0000
Message-ID: <231384.c1558660163@nixpkgs.nixlore.dev>
In-Reply-To: <231384@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#issuecomment-1558660163
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to like

```nix
inherit ((lib.importTOML "${src}/tailord/Cargo.toml").package) version;
```

and the use of `builtins.path`.
