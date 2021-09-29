From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: init 0.3.8
Date: Wed, 29 Sep 2021 23:55:49 +0000
Message-ID: <139954.rc718962181@nixpkgs.nixlore.dev>
In-Reply-To: <139954.rc718880782@nixpkgs.nixlore.dev>
References: <139954@nixpkgs.nixlore.dev> <139954.rc718880782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139954#discussion_r718962181
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/regclient/default.nix b/pkgs/development/tools/regclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  vendorSha256 = "sha256-9sRjP7lxMRdt9D9ElIX+mbYIvCaknWMgDyYl+1/q0/g=";
> +
> +  outputs = [ "out" ] ++ bins;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/regclient/regclient/regclient.VCSRef=${commit}"

Done
