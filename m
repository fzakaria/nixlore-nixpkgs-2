From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {macs2: drop, macs3: init at 3.1.0}
Date: Sat, 12 Dec 2026 21:58:18 +0000
Message-ID: <595180.rc4900869217@nixpkgs.nixlore.dev>
In-Reply-To: <595180.patch.08ab17066808@nixpkgs.nixlore.dev>
References: <595180@nixpkgs.nixlore.dev> <595180.patch.08ab17066808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595180#discussion_r4900869217
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macs3/package.nix b/pkgs/by-name/ma/macs3/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      pname
> +      version
> +      ;
> +    hash = "sha256-quVIuGq2UnF9yigfouM2RfwdyAkSZMy/fOCc+KE1MuA=";
> +  };
> +
> +  buildInputs = [ zlib ];
> +  build-system = with python3.pkgs; [

```suggestion
  build-system = with python3Packages; [
```

preferred for splicing reasons
