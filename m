From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr: init at unstable-2022-10-04
Date: Tue, 25 Jul 2023 11:10:40 +0000
Message-ID: <244930.rc1273375383@nixpkgs.nixlore.dev>
In-Reply-To: <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev> <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930#discussion_r1273375383
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mcumgr/default.nix b/pkgs/tools/admin/mcumgr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "mynewt-mcumgr-cli";
> +    rev = "5c56bd24066c780aad5836429bfa2ecc4f9a944c";
> +    sha256 = "sha256-WyaDnCRyZRwOkZyzNp1ouhNY5HuAvU6U3yUjiB5m+uE=";
> +  };
> +
> +  vendorSha256 = "sha256-EPwV47zeBqxQPtD9QeQTKB64PmMt4HYseg38cI/owwE=";

```suggestion
  vendorHash = "sha256-EPwV47zeBqxQPtD9QeQTKB64PmMt4HYseg38cI/owwE=";
```
