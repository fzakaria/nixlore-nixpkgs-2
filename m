From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utm: init at 3.2.4
Date: Sun, 09 Oct 2022 21:41:05 +0000
Message-ID: <195274.rc990843846@nixpkgs.nixlore.dev>
In-Reply-To: <195274.patch.1fbfdb6bdfe8@nixpkgs.nixlore.dev>
References: <195274@nixpkgs.nixlore.dev> <195274.patch.1fbfdb6bdfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195274#discussion_r990843846
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/utm/default.nix b/pkgs/os-specific/darwin/utm/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +        - Create, manage, run VMs directly from your device
> +        - Hardware accelerated virtualization using Hypervisor.framework and
> +          QEMU
> +        - Boot macOS guests with Virtualization.framework on macOS 12+
> +    '';
> +    homepage = "https://mac.getutm.app/";
> +    downloadPage = "https://github.com/utmapp/${pname}/releases/tag/v${version}";
> +    changelog = downloadPage;

```suggestion
    changelog = "https://github.com/utmapp/${pname}/releases/tag/v${version}";
```

`downloadPage` is more useful when you are using a custom update script.
