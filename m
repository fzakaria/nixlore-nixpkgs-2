From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] align: init at 1.1.3
Date: Thu, 16 Sep 2021 18:11:21 +0000
Message-ID: <137893.rc710360750@nixpkgs.nixlore.dev>
In-Reply-To: <137893.patch.7b6eb919617d@nixpkgs.nixlore.dev>
References: <137893@nixpkgs.nixlore.dev> <137893.patch.7b6eb919617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137893#discussion_r710360750
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/align/default.nix b/pkgs/tools/text/align/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner rev;
> +    repo = pname;
> +    sha256 = "17gs3417633z71kc6l5zqg4b3rjhpn2v8qs8rnfrk4nbwzz4nrq3";
> +  };
> +
> +  doCheck = true;
> +

```suggestion
```
