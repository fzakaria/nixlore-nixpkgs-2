From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Sun, 17 Apr 2022 13:41:12 +0000
Message-ID: <169047.rc851757986@nixpkgs.nixlore.dev>
In-Reply-To: <169047.patch.acca69992cda@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.patch.acca69992cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r851757986
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -521,6 +521,7 @@ in
>    systemd-confinement = handleTest ./systemd-confinement.nix {};
>    systemd-cryptenroll = handleTest ./systemd-cryptenroll.nix {};
>    systemd-escaping = handleTest ./systemd-escaping.nix {};
> +  systemd-initrd-btrfs-raid = handleTest ./systemd-initrd-btrfs-raid {};

```suggestion
  systemd-initrd-btrfs-raid = handleTest ./systemd-initrd-btrfs-raid.nix {};
```
