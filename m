From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojsontoyaml: init at unstable-2020-06-02
Date: Sat, 28 Nov 2020 20:34:55 +0000
Message-ID: <102129.rc532103739@nixpkgs.nixlore.dev>
In-Reply-To: <102129.patch.6493ef3de303@nixpkgs.nixlore.dev>
References: <102129@nixpkgs.nixlore.dev> <102129.patch.6493ef3de303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102129#discussion_r532103739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojsontoyaml/default.nix b/pkgs/development/tools/gojsontoyaml/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "gojsontoyaml";
> +  version = "unstable-2020-06-02";
> +
> +  src = fetchFromGitHub {
> +    rev = "${version}";
> +    owner = "brancz";
> +    repo = "gojsontoyaml";
> +    sha256 = "07sisadpfnzbylzirs5ski8wl9fl18dm7xhbv8imw6ksxq4v467a";

```suggestion
    owner = "brancz";
    repo = "gojsontoyaml";
    rev = version;
    sha256 = "07sisadpfnzbylzirs5ski8wl9fl18dm7xhbv8imw6ksxq4v467a";
```

Also this will not work. Please tag a commit if upstream has not tags.
