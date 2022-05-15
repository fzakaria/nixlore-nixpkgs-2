From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xurls: 2.3.0 -> 2.4.0
Date: Sun, 15 May 2022 16:20:13 +0000
Message-ID: <167123.rc873192177@nixpkgs.nixlore.dev>
In-Reply-To: <167123.patch.7591fec329e3@nixpkgs.nixlore.dev>
References: <167123@nixpkgs.nixlore.dev> <167123.patch.7591fec329e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167123#discussion_r873192177
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xurls/default.nix b/pkgs/tools/text/xurls/default.nix
> @@ -1,24 +1,26 @@
> [...]
>  
>    meta = with lib; {
>      description = "Extract urls from text";
>      homepage = "https://github.com/mvdan/xurls";
>      maintainers = with maintainers; [ koral ];
>      platforms = platforms.unix;
>      license = licenses.bsd3;
> +    mainProgram = "xurls";

Can be dropped if the executable name is pname.

```suggestion
```
