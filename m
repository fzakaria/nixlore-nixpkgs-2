From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciigraph: init at 0.5.1
Date: Tue, 10 Nov 2020 22:53:14 +0000
Message-ID: <103184.rc520925657@nixpkgs.nixlore.dev>
In-Reply-To: <103184.patch.a21867c0f874@nixpkgs.nixlore.dev>
References: <103184@nixpkgs.nixlore.dev> <103184.patch.a21867c0f874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103184#discussion_r520925657
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/asciigraph/default.nix b/pkgs/tools/text/asciigraph/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0aqf64b5d5lf9scvxdx5f3p0vvx5s59mrvr6hcjljg1prksah9ns";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/guptarohit/asciigraph";
> +    description = "Lightweight ASCII line graph ╭┈╯ command line app";
> +    license = licenses.bsd3;
> +    maintainers = maintainers.mmahut;

Should fix the failing eval meta check.
```suggestion
    maintainers = [ maintainers.mmahut ];
```
