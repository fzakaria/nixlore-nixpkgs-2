From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-capacity: init at 0.5.1
Date: Mon, 15 Feb 2021 23:47:38 +0000
Message-ID: <99344.rc576472982@nixpkgs.nixlore.dev>
In-Reply-To: <99344.rc559612163@nixpkgs.nixlore.dev>
References: <99344@nixpkgs.nixlore.dev> <99344.rc559612163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99344#discussion_r576472982
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube-capacity/default.nix b/pkgs/applications/networking/cluster/kube-capacity/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "robscott";
> +    repo = "${pname}";
> +    sha256 = "1h5afm8njaw8rbpzr7yha6036g5d1payjxyn9wig50aq7d9s7r1s";
> +  };
> +
> +  vendorSha256 = "1z5k2l5q043pyxb494k951iv1ika5wifczxprwxica212s3bv8x8";
> +
> +  doCheck = false;

Added tests back for latest release.
