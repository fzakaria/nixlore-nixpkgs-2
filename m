From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive segfaults
Date: Sun, 27 Mar 2022 07:42:08 +0000
Message-ID: <145198.c1079874080@nixpkgs.nixlore.dev>
In-Reply-To: <145198@nixpkgs.nixlore.dev>
References: <145198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145198#issuecomment-1079874080
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@harrisonthorne Can you change your `qt5` config? I'm assuming you have:

```
qt5.platformTheme = "gnome"; qt5.style = "adwaita-dark";
```

Can you try

```
qt5.platformTheme = "gtk2"; qt5.style = "gtk2"
```

and see whether it still crashes?
