From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Tue, 08 Aug 2023 11:39:03 +0000
Message-ID: <246382.rc1286994141@nixpkgs.nixlore.dev>
In-Reply-To: <246382.rc1285097286@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.rc1285097286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1286994141
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-g+eFcJdgP7CQ6ntN17guJa4LdkGIb91mr/NKRPIukP8=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

So be it.
