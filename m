From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: remove
Date: Mon, 22 Aug 2022 11:57:14 +0000
Message-ID: <170423.rc951349670@nixpkgs.nixlore.dev>
In-Reply-To: <170423.rc858790416@nixpkgs.nixlore.dev>
References: <170423@nixpkgs.nixlore.dev> <170423.rc858790416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170423#discussion_r951349670
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -283,6 +283,7 @@ mapAliases ({
>    dbus_libs = throw "'dbus_libs' has been renamed to/replaced by 'dbus'"; # Converted to throw 2022-02-22
>    dbus_tools = throw "'dbus_tools' has been renamed to/replaced by 'dbus.out'"; # Converted to throw 2022-02-22
>    dbvisualizer = throw "dbvisualizer has been removed from nixpkgs, as it's unmaintained"; # Added 2020-09-20
> +  dd-agent = throw "dd-agent has been removed in favor of the newer datadog-agent"; # Added 2022-04-26

I've added the `mkRemovedOptionModule` and rebased in https://github.com/NixOS/nixpkgs/pull/187857.
