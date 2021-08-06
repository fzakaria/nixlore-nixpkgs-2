From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump version kubernetes split yaml 0.3.0
Date: Fri, 06 Aug 2021 12:37:52 +0000
Message-ID: <132893.rc684201447@nixpkgs.nixlore.dev>
In-Reply-To: <132893.patch.59a4378960ca@nixpkgs.nixlore.dev>
References: <132893@nixpkgs.nixlore.dev> <132893.patch.59a4378960ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132893#discussion_r684201447
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubernetes-split-yaml/default.nix b/pkgs/development/tools/kubernetes-split-yaml/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  subPackages = ["."];
> +
> +  vendorSha256 = "0gxvzz5mx84jpanpp9cv7hv1h2j6w4zy42h4wb1zxlidafx3x95x";
> +
> +  meta = with lib; {
> +    description = "Split the 'giant yaml file' into one file pr kubernetes resource";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ "edlimerkaj" ];

You need to add yourself to maintainers-list e.g like I did in https://github.com/NixOS/nixpkgs/pull/112322/commits/a3141361cbfc53ca2c45f37a59cf1de83a19d9ef. Then to this without the quotes.
