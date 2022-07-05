From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:31:44 +0000
Message-ID: <177530.rc913692370@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913692370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix b/pkgs/applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix
> @@ -0,0 +1,131 @@
> [...]
> +    install -Dm644 doc/qutebrowser.1 "$out/share/man/man1/qutebrowser.1"
> +    install -Dm644 misc/org.qutebrowser.qutebrowser.desktop \
> +        "$out/share/applications/org.qutebrowser.qutebrowser.desktop"
> +
> +    # Install icons
> +    for i in 16 24 32 48 64 128 256 512; do
> +        install -Dm644 "qutebrowser/icons/qutebrowser-''${i}x''${i}.png" \
> +            "$out/share/icons/hicolor/''${i}x''${i}/apps/qutebrowser.png"

```suggestion
      install -Dm644 "qutebrowser/icons/qutebrowser-''${i}x''${i}.png" \
        "$out/share/icons/hicolor/''${i}x''${i}/apps/qutebrowser.png"
```
we use 2 spaces except for pure shell files.
