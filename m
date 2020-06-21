From: "jduan" <jduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmod: init at 0.4.0
Date: Sun, 21 Jun 2020 18:10:43 +0000
Message-ID: <91196.rc443243191@nixpkgs.nixlore.dev>
In-Reply-To: <91196.rc443188638@nixpkgs.nixlore.dev>
References: <91196@nixpkgs.nixlore.dev> <91196.rc443188638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91196#discussion_r443243191
X-GitHub-Login: jduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fastmod/default.nix b/pkgs/tools/text/fastmod/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = (stdenv.lib.optional stdenv.isDarwin Security);
> +
> +  meta = with stdenv.lib; {
> +    description = "A utility that makes sweeping changes to large, shared code bases";
> +    homepage = "https://github.com/facebookincubator/fastmod";
> +    license = "Apache-2.0";
> +    maintainers = with maintainers; [ swolchok ];

@danieldk thanks for your quick response and suggestions. I've applied them and added myself as a maintainer. All CI checks passed. PTAL.
