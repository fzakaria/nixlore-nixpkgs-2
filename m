From: "vabene1111" <vabene1111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 05:12:12 +0000
Message-ID: <191532.rc973541671@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973271217@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973271217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973541671
X-GitHub-Login: vabene1111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = srcSha256;
> +  };
> +
> +
> +  meta = with lib; {
> +    homepage = "https://tandoor.dev/";
> +    license = licenses.agpl3Only; # FIXME: sure about that?

the code above is fine with me, the license will stay as it is unless someone who really knows what he does helps me fix it. I have made clear what I want to achive in the issue. Thanks for making the nix package
