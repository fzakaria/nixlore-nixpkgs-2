From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorkscout: init at 1.0
Date: Mon, 06 Sep 2021 04:38:59 +0000
Message-ID: <136813.rc702559124@nixpkgs.nixlore.dev>
In-Reply-To: <136813.patch.38116932f732@nixpkgs.nixlore.dev>
References: <136813@nixpkgs.nixlore.dev> <136813.patch.38116932f732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136813#discussion_r702559124
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dorkscout/default.nix b/pkgs/tools/security/dorkscout/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  vendorSha256 = "05vn9hd5r8cy45b3ixjch17v38p08k8di8gclq0i9rkz9bvy1nph";
> +
> +  meta = with lib; {
> +    description = "Tool to automate the work with Google dorks";
> +    homepage = "https://github.com/R4yGM/dorkscout";
> +    license = licenses.mit;

Software is licensed under Apache.
