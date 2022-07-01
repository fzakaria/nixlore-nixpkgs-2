From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_tmpdir: init at 0.09
Date: Fri, 01 Jul 2022 09:19:08 +0000
Message-ID: <179775.rc911782507@nixpkgs.nixlore.dev>
In-Reply-To: <179775.patch.7bfe1ae1d370@nixpkgs.nixlore.dev>
References: <179775@nixpkgs.nixlore.dev> <179775.patch.7bfe1ae1d370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179775#discussion_r911782507
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_tmpdir/default.nix b/pkgs/os-specific/linux/pam_tmpdir/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://tracker.debian.org/pkg/pam-tmpdir";
> +    description = "PAM module for creating safe per-user temporary directories";
> +    license = licenses.gpl2Only;
> +    maintainer = with maintainers; [ peterhoeg ];

```suggestion
    maintainers = with maintainers; [ peterhoeg ];
```
