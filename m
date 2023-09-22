From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pesign: init at 116
Date: Fri, 22 Sep 2023 17:21:52 +0000
Message-ID: <256720.rc1334648026@nixpkgs.nixlore.dev>
In-Reply-To: <256720.patch.486749fd7851@nixpkgs.nixlore.dev>
References: <256720@nixpkgs.nixlore.dev> <256720.patch.486749fd7851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256720#discussion_r1334648026
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesign/package.nix b/pkgs/by-name/pe/pesign/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rm -rf $out/run
> +  '';
> +
> +  meta = with lib; {
> +    description = "Signing tools for PE-COFF binaries. Compliant with the PE and Authenticode specifications.";
> +    homepage = "https://github.com/rhboot/pesign";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ raitobezarius ];

```suggestion
    maintainers = with maintainers; [ raitobezarius ];
    platforms = platforms.linux;
```
