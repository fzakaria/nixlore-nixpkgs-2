From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 18:23:12 +0000
Message-ID: <189977.rc1014335481@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.dcb0eaf66d3a@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.dcb0eaf66d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014335481
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -0,0 +1,291 @@
> [...]
> +    echo "original flags to $prog:" >&2
> +    printf "  %q\n" ${params+"${params[@]}"} >&2
> +    echo "extra flags after to $prog:" >&2
> +    printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
> +fi
> +
> +PATH="$path_backup"
> +# Old bash workaround, see above.

Does this apply to the preceding line or what follows? The next line being blank makes it a little confusing.
