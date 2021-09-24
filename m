From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Fri, 24 Sep 2021 12:27:56 +0000
Message-ID: <139294.rc715569162@nixpkgs.nixlore.dev>
In-Reply-To: <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r715569162
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/default.nix b/pkgs/applications/science/logic/kissat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "kissat";
> +    rev = "abfa45fb782fa3b7c6e2eb6b939febe74d7270b7";
> +    sha256 = "06pbmkjxgf2idhsrd1yzvbxr2wf8l06pjb38bzbygm6n9ami89b8";
> +  };
> +
> +  buildInputs = [ drat-trim ];
> +  outputs = [ "out" "dev" "lib" ];
> +  doCheck = true;

```suggestion
  outputs = [ "out" "dev" "lib" ];
  
  checkInputs = [ drat-trim p7zip ];
  doCheck = true;
```
