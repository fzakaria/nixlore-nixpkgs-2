From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click-shell: init at 2.1
Date: Sun, 23 Oct 2022 13:46:43 +0000
Message-ID: <197366.rc1002713247@nixpkgs.nixlore.dev>
In-Reply-To: <197366.patch.2c2776b1881c@nixpkgs.nixlore.dev>
References: <197366@nixpkgs.nixlore.dev> <197366.patch.2c2776b1881c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197366#discussion_r1002713247
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-shell/default.nix b/pkgs/development/python-modules/click-shell/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pythonImportsCheck = [
> +    "click_shell"
> +  ];
> +
> +  preCheck = "export HOME=$(mktemp -d)";
> +
> +  meta = with lib; {
> +    description = "This is an extension to click that easily turns your click app into a shell utility. It is built on top of the built in python cmd module, with modifications to make it work with click. It adds a 'shell' mode with command completion to any click app.";

```suggestion
    description = "An extension to click that easily turns your click app into a shell utility";
    longDescription = ''
      This is an extension to click that easily turns your click app into a
      shell utility. It is built on top of the built in python cmd module,
      with modifications to make it work with click. It adds a 'shell' mode
      with command completion to any click app.
    '';
```
