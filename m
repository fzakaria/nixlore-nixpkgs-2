From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliam: init at 1.0.0
Date: Fri, 13 May 2022 09:06:22 +0000
Message-ID: <172361.rc872165559@nixpkgs.nixlore.dev>
In-Reply-To: <172361.rc869500754@nixpkgs.nixlore.dev>
References: <172361@nixpkgs.nixlore.dev> <172361.rc869500754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172361#discussion_r872165559
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cliam/default.nix b/pkgs/tools/security/cliam/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/$pname
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cloud agnostic IAM permissions enumerator";
> +    homepage = "https://github.com/securisec/cliam";
> +    license = licenses.gpl3Only;

There is no mentioning of "any later...". Thus, we assume that it's "Only".
