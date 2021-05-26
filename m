From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fn-cli: init at 0.6.6
Date: Wed, 26 May 2021 09:27:27 +0000
Message-ID: <124447.rc639555868@nixpkgs.nixlore.dev>
In-Reply-To: <124447.patch.53548f6755c2@nixpkgs.nixlore.dev>
References: <124447@nixpkgs.nixlore.dev> <124447.patch.53548f6755c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124447#discussion_r639555868
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fn-cli/default.nix b/pkgs/applications/networking/cluster/fn-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  meta = with lib; {
> +    description = "Command-line tool for the fn project";
> +    homepage = "https://fnproject.io";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.c4605 ];
> +  };

Usually goes to the end of the file
