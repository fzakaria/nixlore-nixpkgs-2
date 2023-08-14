From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Mon, 14 Aug 2023 20:22:58 +0000
Message-ID: <228504.c1678005888@nixpkgs.nixlore.dev>
In-Reply-To: <228504@nixpkgs.nixlore.dev>
References: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504#issuecomment-1678005888
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have

```nix
(self: super: {
    inherit (pkgsUnstable) gnomeExtensions;
})
```

as an overlay. How to apply something like that when using flakes, I have no idea.
