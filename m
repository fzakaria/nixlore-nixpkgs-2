From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 4.2.8 -> 4.6.1
Date: Tue, 30 Mar 2021 08:17:48 +0000
Message-ID: <117939.rc603881436@nixpkgs.nixlore.dev>
In-Reply-To: <117939.patch.5bbadc0de239@nixpkgs.nixlore.dev>
References: <117939@nixpkgs.nixlore.dev> <117939.patch.5bbadc0de239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117939#discussion_r603881436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -56,12 +57,15 @@ let
> [...]
>  in {
>    charles4 = (generic {
> -    version = "4.2.8";
> -    sha256 = "1jzjdhzxgrq7pdfryfkg0hsjpyni14ma4x8jbdk1rqll78ccr080";
> +    version = "4.6.1";
> +    sha256 = "1kl83jjj5wjhdpj34gcj04vf1asxlqlfx9zi91ln4v90swlaaclv";
> +    platform = "_amd64";
> +    jdk = jdk11;

Is a jre missing here?
