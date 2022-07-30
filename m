From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfz: init at 0.7.0
Date: Sat, 30 Jul 2022 12:04:47 +0000
Message-ID: <183911.rc933797898@nixpkgs.nixlore.dev>
In-Reply-To: <183911.patch.e48b2302c0c5@nixpkgs.nixlore.dev>
References: <183911@nixpkgs.nixlore.dev> <183911.patch.e48b2302c0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183911#discussion_r933797898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sfz/default.nix b/pkgs/tools/misc/sfz/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A simple static file serving command-line tool written in Rust";
> +    homepage = "https://github.com/weihanglo/sfz";
> +    license = with licenses; [asl20 /* or */ mit];

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
