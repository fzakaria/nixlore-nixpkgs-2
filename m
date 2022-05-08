From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: init at 0.8.0
Date: Sun, 08 May 2022 14:44:51 +0000
Message-ID: <172050.rc867501857@nixpkgs.nixlore.dev>
In-Reply-To: <172050.patch.f1d34a1a0114@nixpkgs.nixlore.dev>
References: <172050@nixpkgs.nixlore.dev> <172050.patch.f1d34a1a0114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172050#discussion_r867501857
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtkflow/default.nix b/pkgs/development/libraries/libgtkflow/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    "-Denable_valadoc=true"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Flow graph widget for Gtk3";

```suggestion
    description = "Flow graph widget for GTK 3";
```
