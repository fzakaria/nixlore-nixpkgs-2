From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 07:41:52 +0000
Message-ID: <256601.rc1334008476@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334008476
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +    cmake $cmakeFlags .
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://fd.io/";
> +    description =
> +      "VPP is a fast, scalable layer 2-4 multi-platform network stack";

Descriptions should not contain the package name, as they will be displayed next to each other

```suggestion
      "A fast, scalable layer 2-4 multi-platform network stack";
```
