From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.2.1 -> 0.6.6
Date: Sun, 06 Jun 2021 07:00:32 +0000
Message-ID: <125910.rc646085747@nixpkgs.nixlore.dev>
In-Reply-To: <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
References: <125910@nixpkgs.nixlore.dev> <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125910#discussion_r646085747
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -2,27 +2,25 @@
>    libevdev, udev }:

```suggestion
  libevdev, udev, boost }:
```
