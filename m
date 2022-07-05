From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:34:14 +0000
Message-ID: <177530.rc913694223@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913694223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix b/pkgs/applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix
> @@ -0,0 +1,131 @@
> [...]
> +, withPdfReader      ? true
> +, withMediaPlayback  ? true
> +, pipewireSupport    ? stdenv.isLinux
> +, pipewire_0_2
> +}:
> +
> +assert withMediaPlayback -> gst_all_1 != null;
> +

```suggestion
```
