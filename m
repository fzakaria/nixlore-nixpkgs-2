From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 24 Jul 2022 09:21:11 +0000
Message-ID: <176819.c1193279502@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1193279502
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there was an env var to change the global fallback presets we could wrap the binary so every time it runs it points to XYZ_GLOBAL_CONFIG=somepath

@LinusDierheimer will this be possible for the default config (not user overridable config) only?



> > What will it contain? I think I can add it later on, after this gets merged.
> 
> Example:
> 
> ```
>   programs.fastfetch = {
>   enable = true;
>     settings = {
>       color = "cyan";
>       kernel-format = "{1} {2}";
>       load-user-config = false;
>     };
>     structure = [ "Title" "Separator" "OS" "Host" "Kernel" ];
>   };
> ```
> 
> Result:
> 
> ```
> --structure Title:Separator:OS:Host:Kernel
> --color cyan
> --kernel-format {1} {2}
> --load-user-config false
> ```

Sounds good to me, I'll try implementing it.

---

Is this package working fine otherwise?
