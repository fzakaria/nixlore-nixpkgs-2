From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-jtalk: init at 1.11
Date: Fri, 07 Feb 2025 20:32:30 +0000
Message-ID: <203607.rc1947147854@nixpkgs.nixlore.dev>
In-Reply-To: <203607.patch.64e40e3f50cb@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev> <203607.patch.64e40e3f50cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607#discussion_r1947147854
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-jtalk/package.nix b/pkgs/by-name/op/open-jtalk/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Japanese text-to-speech synthesis system";
> +    homepage = "https://open-jtalk.sourceforge.net/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ yorwba ];
> +  };

```suggestion
    mainProgram = "open_jtalk";
  };
```
