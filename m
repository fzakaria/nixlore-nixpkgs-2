From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 04 Mar 2021 17:18:33 +0000
Message-ID: <114000.c790784005@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-790784005
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I only need this to test with nvidia?

```nix
{
  boot.plymouth.enable = true;
  initrd.availableKernelModules = [ "nvidia" ];
}
```

I don't see plymouth while booting. I'm using systemd-boot.
