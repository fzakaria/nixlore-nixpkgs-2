From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia hardware video decode/CUDA broke
Date: Sat, 18 Feb 2023 17:07:09 +0000
Message-ID: <216628.c1435718740@nixpkgs.nixlore.dev>
In-Reply-To: <216628@nixpkgs.nixlore.dev>
References: <216628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216628#issuecomment-1435718740
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the same issue here but with plain ffmpeg (both when invoked through Jellyfin as well as CLI):
![image](https://user-images.githubusercontent.com/5892127/219878681-4bd09030-d40e-4c15-841a-05f5207a703d.png)

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.11, NixOS, 23.05 (Stoat), 23.05.20230213.545c7a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/yxcvhxxlq7q6284hmwzvnzcg1g5aph47-source`
```

To anyone investigating this issue, this started happening when I updated my flake from 06999209d7a0043d4372e38f57cffae00223d592 to 545c7a31e5dedea4a6d372712a18e00ce097d462.
