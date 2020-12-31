From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Thu, 31 Dec 2020 20:27:32 +0000
Message-ID: <107834.rc550686179@nixpkgs.nixlore.dev>
In-Reply-To: <107834.rc550612519@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev> <107834.rc550612519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#discussion_r550686179
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fish-plugins/build-fish-plugin.nix b/pkgs/misc/fish-plugins/build-fish-plugin.nix
> @@ -0,0 +1,77 @@
> [...]
> +  rtpPath = "share/fish";
> +
> +  mapToFuncPath = v:
> +    if lib.isString v
> +    then v
> +    else "${v}/${rtpPath}/vendor_functions.d";
> +
> +  fishWithFunctionPath = plugins: let

> This is a bit involved though and I'd prefer to keep that for a separate pull request.

Yeah, I agree.
