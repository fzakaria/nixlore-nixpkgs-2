From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todo: init at 2.4
Date: Mon, 28 Mar 2022 13:29:54 +0000
Message-ID: <164045.rc836432098@nixpkgs.nixlore.dev>
In-Reply-To: <164045.rc833800428@nixpkgs.nixlore.dev>
References: <164045@nixpkgs.nixlore.dev> <164045.rc833800428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164045#discussion_r836432098
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/todo/default.nix b/pkgs/tools/misc/todo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Simple todo cli program written in rust";
> +    homepage = "https://github.com/sioodmy/todo";
> +    license = licenses.gpl3;

No, you can force push to PR as you've already done :)
