From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jcli: init at 0.0.41
Date: Mon, 20 Mar 2023 00:14:52 +0000
Message-ID: <216043.rc1141509110@nixpkgs.nixlore.dev>
In-Reply-To: <216043.patch.00b5e39534f0@nixpkgs.nixlore.dev>
References: <216043@nixpkgs.nixlore.dev> <216043.patch.00b5e39534f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216043#discussion_r1141509110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jcli/default.nix b/pkgs/development/tools/misc/jcli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-bmPnxFvdKU5zuMsCDboSOxP5f7NnMRwS/gN0sW7eTRA=";
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mv $out/bin/{jenkins-cli,jcli}

```suggestion
    ln -s $out/bin/{jenkins-cli,jcli}
```
