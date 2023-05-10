From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adbfs-rootless: 2016-10-02 -> unstable-2023-03-21
Date: Wed, 10 May 2023 10:20:02 +0000
Message-ID: <231040.c1541877092@nixpkgs.nixlore.dev>
In-Reply-To: <231040@nixpkgs.nixlore.dev>
References: <231040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231040#issuecomment-1541877092
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be something like

```
  adbfs-rootless = callPackage ../development/mobile/adbfs-rootless {
    adb = androidenv.androidPkgs_9_0.platform-tools;
  };
```

in `pkgs/top-level/all-packages.nix`, I guess that override should be removed / updated as well?
