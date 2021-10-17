From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kn: init at 0.26.0
Date: Sun, 17 Oct 2021 01:07:14 +0000
Message-ID: <141928.rc730334480@nixpkgs.nixlore.dev>
In-Reply-To: <141928.patch.3575f790b295@nixpkgs.nixlore.dev>
References: <141928@nixpkgs.nixlore.dev> <141928.patch.3575f790b295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141928#discussion_r730334480
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kn/default.nix b/pkgs/applications/networking/cluster/kn/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The Knative client kn is your door to the Knative world. It allows you to create Knative resources interactively from the command line or from within scripts";
> +    homepage = "https://github.com/knative/client";
> +    changelog = "https://github.com/knative/client/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.bryanasdev000 ];

```suggestion
    maintainers = with maintainers; [ bryanasdev000 ];
```
