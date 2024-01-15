From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 15 Jan 2024 14:15:00 +0000
Message-ID: <248972.rc1452428823@nixpkgs.nixlore.dev>
In-Reply-To: <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1452428823
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
> @@ -0,0 +1,21 @@
> [...]
> +  npmDepsHash = "sha256-4kLWCW8kJQqLG9uprre/Hu9JpH9RwqDUeD9WPVvkHQc=";
> +
> +  postBuild = ''
> +    cp -r dist $out
> +  '';
> +
> +  dontInstall = true;
> +}

```suggestion

  meta = meta // {
    description = "${meta.description} (UI data)";
  };
}
```
