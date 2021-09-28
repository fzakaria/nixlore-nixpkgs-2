From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Tue, 28 Sep 2021 12:10:53 +0000
Message-ID: <137833.rc717510361@nixpkgs.nixlore.dev>
In-Reply-To: <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev> <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#discussion_r717510361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorSha256 = "0789wq4d9cynyadvlwahs4586gc3p78gdpv5wf733lpv1h5rjbv3";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${version}"

```suggestion
    "-X main.version=${version}"
```
