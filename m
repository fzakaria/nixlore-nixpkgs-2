From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Thu, 20 Aug 2020 21:07:35 +0000
Message-ID: <95874.c677905365@nixpkgs.nixlore.dev>
In-Reply-To: <95874@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#issuecomment-677905365
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing:

```
sommelier --master  --display=wayland-0 --socket=wayland-1
sommelier -X --display=wayland-1 xterm
```

I am still getting following errors:

```
xdg_surface@61: error 3: xdg_surface has never been configured
```

This is most likely to be fixed with: https://patches.videolan.org/patch/20875/
