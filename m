From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 18 Apr 2022 16:54:24 +0000
Message-ID: <161788.c1101562418@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101562418
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I let a friend (Windows user) test the install with Plasma Installer image on an old laptop. The installer complained about missing internet (known issue), but it crashed when we tried to start the installer again.

I started it in terminal to see the issue.

![Screenshot_20220418_162112](https://user-images.githubusercontent.com/91113/163842899-d014796a-f984-4360-b789-1296336e5afa.png)

![Screenshot_20220418_162415](https://user-images.githubusercontent.com/91113/163842927-c634c8e5-c5be-42cf-805e-1956597ce627.png)

Now we try GNOME.

Update: The Installer was good, but installation failed. The hardware config included unfree software (broadcom driver) and the installer has no option to allow unfree software.

http://termbin.com/3he5

We failed to install NixOS on the hardware (Dell Inspiron 1545).
