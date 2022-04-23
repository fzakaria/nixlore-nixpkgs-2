From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mauikit index-fm: Missing icons
Date: Sat, 23 Apr 2022 11:56:15 +0000
Message-ID: <168102.c1107459409@nixpkgs.nixlore.dev>
In-Reply-To: <168102@nixpkgs.nixlore.dev>
References: <168102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168102#issuecomment-1107459409
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to work by changing the style:
```
    gtk.iconTheme = {
      package = pkgs.breeze-icons;
      name = "breeze-dark";
    };
    gtk.theme = {
      package = pkgs.breeze-gtk;
      name = "Breeze-Dark";
    };

    qt = {
      enable = true;
      style.name = "qt5ct";
    };
```

![image](https://user-images.githubusercontent.com/757752/164893471-b9a0afa7-d7c9-403a-a48d-b745816696e8.png)
