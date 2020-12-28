From: "anhdle14" <anhdle14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Mon, 28 Dec 2020 02:19:06 +0000
Message-ID: <107028.rc549192917@nixpkgs.nixlore.dev>
In-Reply-To: <107028.rc548921331@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.rc548921331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r549192917
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "VZhI1oJ2EDZGyz3iI6/KYvJq4BGafzR+rcSgHqlUDrA=";
> +  };
> +
> +  propagatedBuildInputs =  [
> +    lark-parser
> +    nose

I will change this to `buildInputs`.

Sorry, I didn't carefully choose the dependencies' type.
