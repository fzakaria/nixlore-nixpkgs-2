From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krankerl: init at 0.13.0
Date: Mon, 05 Apr 2021 11:26:03 +0000
Message-ID: <118582.rc607042080@nixpkgs.nixlore.dev>
In-Reply-To: <118582.patch.35c0dd291aed@nixpkgs.nixlore.dev>
References: <118582@nixpkgs.nixlore.dev> <118582.patch.35c0dd291aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118582#discussion_r607042080
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/krankerl/default.nix b/pkgs/development/tools/krankerl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  checkInputs = [
> +    file
> +  ];
> +
> +  meta = with lib; {
> +    description = " A CLI helper to manage, package and publish Nextcloud apps ";
> +    homepage = "https://github.com/ChristophWurst/krankerl";
> +    license = licenses.gpl3;

The test apps in the repo are AGPL3+. The `LICENSE` file says GPLv3. Thus `license` should be `gpl3Only`.

```suggestion
    license = licenses.gpl3Only;
```
