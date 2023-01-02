From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Mon, 02 Jan 2023 23:31:50 +0000
Message-ID: <208780.rc1060211129@nixpkgs.nixlore.dev>
In-Reply-To: <208780.patch.611b1d53b74a@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.patch.611b1d53b74a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060211129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -226,6 +226,38 @@ in
> [...]
> +            RestrictNamespaces = true;
> +            LockPersonality = true;
> +            MemoryDenyWriteExecute = true;
> +            RestrictRealtime = true;
> +            RestrictSUIDSGID = true;
> +            RemoveIPC = true;
> +            PrivateMounts = true;
> +            # System Call Filtering

```suggestion
```
