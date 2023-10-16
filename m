From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Mon, 16 Oct 2023 22:58:03 +0000
Message-ID: <225782.rc1361341090@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1361341090
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adaptivemm/default.nix b/pkgs/os-specific/linux/adaptivemm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A userspace daemon for proactive free memory management";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ cmm ];
> +  };

```suggestion
  meta = with lib; {
    description = "A userspace daemon for proactive free memory management";
    homepage = "https://github.com/oracle/adaptivemm";
    license = licenses.gpl2;
    platforms = platforms.linux;
    maintainers = with maintainers; [ cmm ];
    mainProgram = "adaptivemmd";
  };
```
