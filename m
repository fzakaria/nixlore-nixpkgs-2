From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Tue, 19 Nov 2024 07:47:59 +0000
Message-ID: <244062.rc1847807353@nixpkgs.nixlore.dev>
In-Reply-To: <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1847807353
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-unwrapped/package.nix b/pkgs/by-name/ba/bambu-unwrapped/package.nix
> @@ -0,0 +1,361 @@
> [...]
> +  pname = "bambu-unwrapped";
> +  version = "2024.03";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferrandi";
> +    repo = "PandA-bambu";
> +    rev = "v${version}";
> +    hash = "sha256-TPcVrQqk2SHHTYrBwpl1f8YM5qONEpRwcAetmFAfFWM=";

```suggestion
    hash = "sha256-vcyjmIAvwsEby7mpVZcOS8d3maIcDgxa/8xxxRWmY28=";
```
