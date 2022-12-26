From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: init at 1.0.2
Date: Mon, 26 Dec 2022 02:53:07 +0000
Message-ID: <206720.rc1057038350@nixpkgs.nixlore.dev>
In-Reply-To: <206720.patch.2452bd1c491f@nixpkgs.nixlore.dev>
References: <206720@nixpkgs.nixlore.dev> <206720.patch.2452bd1c491f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206720#discussion_r1057038350
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Vulnerability scanner written in Go which uses the data provided by https://osv.dev";
> +    homepage = "https://github.com/google/osv-scanner";
> +    changelog = "https://github.com/google/osv-scanner/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [stehessel];

if you would like assistance with maintenance, free to add me, otherwise ignore:
```suggestion
    maintainers = with maintainers; [stehessel urandom];
```
