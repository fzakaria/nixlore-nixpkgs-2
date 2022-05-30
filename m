From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 00:51:24 +0000
Message-ID: <175128.rc884350903@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884326935@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884326935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884350903
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     ::: {.tip}
> +     If you don't have a favorite desktop and don't know which one to choose,
> +     you can stick to either GNOME or Plasma. They have a quite different
> +     design, so you should be able to choose which one you like better.
> +     They are both popular choices and well tested on NixOS.
> +     :::
> +
> +6.   You have the option to allow unfree software in the next screen.

yes. there is a detailed description in the installer

![Screenshot from 2022-05-30 02-51-00](https://user-images.githubusercontent.com/91113/170899056-3bd32229-4048-4ac1-b471-4ae340efe2c9.png)


(it does not enable unfree gpu drivers, but e.g. wifi drivers)
