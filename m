From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movine: init at 0.11.0
Date: Tue, 27 Apr 2021 07:32:31 +0000
Message-ID: <120754.rc620940444@nixpkgs.nixlore.dev>
In-Reply-To: <120754.patch.25cd84fd1941@nixpkgs.nixlore.dev>
References: <120754@nixpkgs.nixlore.dev> <120754.patch.25cd84fd1941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120754#discussion_r620940444
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/movine/default.nix b/pkgs/development/tools/database/movine/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0rms8np8zd23xzrd5avhp2q1ndhdc8f49lfwpff9h0slw4rnzfnj";
> +  };
> +
> +  cargoSha256 = "sha256-4ghfenwmauR4Ft9n7dvBflwIMXPdFq1vh6FpIegHnZk=";
> +
> +  nativeBuildInputs = with pkgs; [ pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
