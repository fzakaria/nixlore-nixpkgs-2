From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmagent: init at 1.82.0
Date: Sun, 09 Oct 2022 10:55:31 +0000
Message-ID: <195205.rc990772612@nixpkgs.nixlore.dev>
In-Reply-To: <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
References: <195205@nixpkgs.nixlore.dev> <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195205#discussion_r990772612
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
> @@ -0,0 +1,107 @@
> [...]
> +      '';
> +    };
> +
> +    remoteWriteUrl = mkOption {
> +      default = "http://localhost:8428/api/v1/write";
> +      type = types.str;
> +      description = ''
> +        The remote storage endpoint such as VictoriaMetrics

```suggestion
        The remote storage endpoint such as VictoriaMetrics
```
