From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manix: 0.6.3 -> 0.7.1
Date: Sun, 22 Oct 2023 14:48:20 +0000
Message-ID: <260061.rc1367918614@nixpkgs.nixlore.dev>
In-Reply-To: <260061.patch.cae152970606@nixpkgs.nixlore.dev>
References: <260061@nixpkgs.nixlore.dev> <260061.patch.cae152970606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260061#discussion_r1367918614
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/manix/default.nix b/pkgs/tools/nix/manix/default.nix
> @@ -1,25 +1,29 @@
> [...]
> -    owner = "mlvzk";
> -    repo  = pname;
> -    rev = "v${version}";
> -    sha256 = "1b7xi8c2drbwzfz70czddc4j33s7g1alirv12dwl91hbqxifx8qs";
> +    repo = pname;
> +    owner = "lecoqjacob";
> +    rev = "${version}";
> +    sha256 = "sha256-kTQbeOIGG1HmbsXKfXw5yCZ49kGufbGiCkkIRMTwcsg=";

```suggestion
    hash = "sha256-kTQbeOIGG1HmbsXKfXw5yCZ49kGufbGiCkkIRMTwcsg=";
```
