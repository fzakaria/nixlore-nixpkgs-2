From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeone: init at 1.2.1
Date: Thu, 27 May 2021 02:58:00 +0000
Message-ID: <124238.rc640253375@nixpkgs.nixlore.dev>
In-Reply-To: <124238.patch.b58a958ffb96@nixpkgs.nixlore.dev>
References: <124238@nixpkgs.nixlore.dev> <124238.patch.b58a958ffb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124238#discussion_r640253375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeone/default.nix b/pkgs/applications/networking/cluster/kubeone/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Automate cluster operations on all your cloud, on-prem, edge, and IoT environments.";
> +    homepage = "https://kubeone.io/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ lblasc ];
> +    platforms = lib.platforms.unix;

```suggestion
```
