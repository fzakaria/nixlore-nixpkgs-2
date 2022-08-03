From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] home-assistant: 2022.7.7 -> 2022.8.0
Date: Wed, 03 Aug 2022 21:18:23 +0000
Message-ID: <185037.rc937146855@nixpkgs.nixlore.dev>
In-Reply-To: <185037.patch.b933abab3f74@nixpkgs.nixlore.dev>
References: <185037@nixpkgs.nixlore.dev> <185037.patch.b933abab3f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185037#discussion_r937146855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bluetooth-adapters/default.nix b/pkgs/development/python-modules/bluetooth-adapters/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    async-timeout
> +    dbus-next
> +  ];
> +
> +  pythonImportsCheck = [

```suggestion
  pythonImportsCheck = [
    "bluetooth_adapters"
```
