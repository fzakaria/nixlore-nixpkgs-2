From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k0sctl: init at 0.9.0
Date: Tue, 13 Jul 2021 07:57:45 +0000
Message-ID: <130060.rc668519763@nixpkgs.nixlore.dev>
In-Reply-To: <130060.patch.cf06420c478b@nixpkgs.nixlore.dev>
References: <130060@nixpkgs.nixlore.dev> <130060.patch.cf06420c478b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130060#discussion_r668519763
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k0sctl/default.nix b/pkgs/applications/networking/cluster/k0sctl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorSha256 = "sha256-bsXXWyeZXZLV6igEvyvPpS92FruGiLDx/5CCTKPe0EU=";
> +
> +  meta = {
> +    description = "A bootstrapping and management tool for k0s clusters.";
> +    homepage = "https://k0sproject.io/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ nickcao ];

```suggestion
  meta = with lib; {
    description = "A bootstrapping and management tool for k0s clusters.";
    homepage = "https://k0sproject.io/";
    license = licenses.asl20;
    maintainers = with maintainers; [ nickcao ];
```
