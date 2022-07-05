From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:22:30 +0000
Message-ID: <177530.rc913685154@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913685154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/6.x.nix b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  passthru = {
> +    inherit wrapQtAppsHook;
> +  };
> +
> +  meta = with lib; {
> +    description = "Python bindings for Qt6 WebEngine";
> +    homepage    = "http://www.riverbankcomputing.co.uk";

```suggestion
    homepage    = "https://riverbankcomputing.com/";
```
