From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Thu, 18 May 2023 16:13:40 +0000
Message-ID: <230900.rc1198014914@nixpkgs.nixlore.dev>
In-Reply-To: <230900@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1198014914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon_spin/default.nix b/pkgs/development/tools/fermyon_spin/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  }.${system} or (throw "Unsupported system: ${system}");
> +
> +  packageHash = {
> +    x86_64-linux = "sha256-bgTj0+YwFYkPuOZNizEQG74JfXlzQVEoSSJPTvYNToQ=";
> +    aarch64-linux = "sha256-ayCEoIn3RBsvhhaZG8t6Fjht1ps4uafWH+TZMANAbBo=";
> +    x86_64-darwin = "sha256-e3pg5bEwruT1IQcyNvo7ZoShhPu8dqxKo/Rev4rHAcs=";
> +    aarch64-darwin = "sha256-kxi40r5s3G1HmL0o4UCGquAT3MAOspO934XTxVYCpaw=";
> +  }.${system} or (throw "Unsupported system: ${system}");

Move those into a let in
