From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-graft: init at 0.2.6
Date: Fri, 01 Jul 2022 03:34:17 +0000
Message-ID: <179518.rc911588561@nixpkgs.nixlore.dev>
In-Reply-To: <179518.rc910688128@nixpkgs.nixlore.dev>
References: <179518@nixpkgs.nixlore.dev> <179518.rc910688128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179518#discussion_r911588561
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/go-graft/default.nix b/pkgs/applications/networking/go-graft/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  ldflags = [ "-X github.com/mzz2017/gg/cmd.Version=${version}" "-s" "-w" "-buildid=" ];
> +  vendorSha256 = "sha256-/ckudHo/ttNct+yrQYQEaC6hX+p+Q6M1I/cjJCgjYLk=";
> +
> +  meta = with lib; {
> +    description = "A command-line tool for one-click proxy in your research and development without installing v2ray or anything else";
> +    homepage = "https://github.com/mzz2017/gg";
> +    license = licenses.agpl3;

Fixed.
