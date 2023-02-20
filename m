From: "matthew-levan" <matthew-levan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 19:22:38 +0000
Message-ID: <216731.rc1112270940@nixpkgs.nixlore.dev>
In-Reply-To: <216731.rc1112180127@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.rc1112180127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112270940
X-GitHub-Login: matthew-levan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vere/default.nix b/pkgs/misc/vere/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    name = "vere";
> +    homepage = "https://urbit.org";
> +    description = "An operating function";
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
> +    maintainers = [ maintainers.matthew-levan ];
> +  };

Great, done. Thank you!
