From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: init at 1.43.2
Date: Thu, 21 Jan 2021 16:31:53 +0000
Message-ID: <110339.rc562022105@nixpkgs.nixlore.dev>
In-Reply-To: <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
References: <110339@nixpkgs.nixlore.dev> <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110339#discussion_r562022105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jfrog-cli/default.nix b/pkgs/development/tools/misc/jfrog-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  CGO_ENABLED = 0;
> +
> +  vendorSha256 = "1imlc8vmhph9gy4c9xyr2czfyh42p9crh37h5axc5939lnn4x9z6";
> +
> +  # Extracted from build/build.sh.
> +  buildFlagsArray = [
> +    "-ldflags=-w -extldflags '-static'"

```suggestion
    "-ldflags=-s -w -extldflags '-static'"
```
