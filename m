From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Sat, 20 Mar 2021 07:42:39 +0000
Message-ID: <116937.rc598078198@nixpkgs.nixlore.dev>
In-Reply-To: <116937.patch.6c89e52a89d6@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev> <116937.patch.6c89e52a89d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#discussion_r598078198
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -19,6 +19,7 @@
>  , tornado
>  , jupyter_client
>  , defusedxml
> +, substituteAll

Don't think this is needed, because you use the substitute* bash functions, instead of the substitute* Nix function.
