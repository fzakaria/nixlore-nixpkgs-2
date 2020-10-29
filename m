From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Thu, 29 Oct 2020 17:27:27 +0000
Message-ID: <101109.rc514438461@nixpkgs.nixlore.dev>
In-Reply-To: <101109.rc509229997@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.rc509229997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r514438461
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "18q7zdzpx2ixka69hgmbw072bw7q5m4wyfplbznjmk8zk3vr3spd";
> +  };
> +
> +  propagatedBuildInputs = [ inform ];
> +
> +  meta = with lib; {
> +    description = "A human friendly data format";
> +    homepage = "https://nestedtext.org";

Done. Thanks for the suggestion!
