From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bore-cli: init at 0.2.1
Date: Tue, 12 Apr 2022 14:49:19 +0000
Message-ID: <168061.rc848529749@nixpkgs.nixlore.dev>
In-Reply-To: <168061.patch.c64db264bb87@nixpkgs.nixlore.dev>
References: <168061@nixpkgs.nixlore.dev> <168061.patch.c64db264bb87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168061#discussion_r848529749
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bore-cli/default.nix b/pkgs/tools/networking/bore-cli/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "bore";
> +    rev = "v${version}";
> +    sha256 = "sha256-k1QpNpN6MVt7+PIDFcJtd7yD1ZpBJ9GFBBagVArRifs=";
> +  };
> +
> +  cargoSha256 = "sha256-fNsMNU4npChqyIeonMSc6AjcBxVYVJhiG++HkQ3FM9M=";
> +
> +  # tests do not find grcov path correctly

Comment unrelated?
