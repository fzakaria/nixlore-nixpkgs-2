From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Tue, 30 Nov 2021 13:21:55 +0000
Message-ID: <147015.rc759272203@nixpkgs.nixlore.dev>
In-Reply-To: <147015.patch.184f4f661842@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev> <147015.patch.184f4f661842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#discussion_r759272203
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_itk/default.nix b/pkgs/servers/http/apache-modules/mod_itk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/modules
> +    ${apacheHttpd.dev}/bin/apxs -S LIBEXECDIR=$out/modules -i mpm_itk.la
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "an MPM (Multi-Processing Module) for the Apache web server.";

```suggestion
    description = "An MPM (Multi-Processing Module) for the Apache web server";
```
