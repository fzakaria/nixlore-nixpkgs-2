From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocm: init at 0.1.62
Date: Sun, 27 Mar 2022 10:23:27 +0000
Message-ID: <165483.rc835884872@nixpkgs.nixlore.dev>
In-Reply-To: <165483.patch.d252b804df70@nixpkgs.nixlore.dev>
References: <165483@nixpkgs.nixlore.dev> <165483.patch.d252b804df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165483#discussion_r835884872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ocm/default.nix b/pkgs/applications/networking/cluster/ocm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "CLI for the Red Hat OpenShift Cluster Manager";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/openshift-online/ocm-cli";
> +    maintainers = with maintainers; [ stehessel ];
> +    platforms = platforms.unix;

```suggestion
```
