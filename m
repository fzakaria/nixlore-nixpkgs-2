From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Fri, 22 Sep 2023 02:20:31 +0000
Message-ID: <251898.c1730715139@nixpkgs.nixlore.dev>
In-Reply-To: <251898@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#issuecomment-1730715139
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share an example on how to use `dtbSource` properly? I tried to test this by replacing an expression in my config, and I'm having trouble getting it working.

I have `dtbs/my-device-tree.dts` in my Nix repo. I tried this config:

```nix
{
  hardware.deviceTree = {
    dtbSource = ./dtbs;
  };
}
```

but then `result/dtbs/` contains only the source `dts` and no compiled `dtbs`.
