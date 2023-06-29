From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: init at unstable-2022-11-01
Date: Thu, 29 Jun 2023 14:12:56 +0000
Message-ID: <240232.rc1246680886@nixpkgs.nixlore.dev>
In-Reply-To: <240232.patch.635fd5f1610d@nixpkgs.nixlore.dev>
References: <240232@nixpkgs.nixlore.dev> <240232.patch.635fd5f1610d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240232#discussion_r1246680886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc-9front/default.nix b/pkgs/shells/rc-9front/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "The 9front shell";
> +    longDescription = "unix port of 9front rc";
> +    homepage = "http://shithub.us/cinap_lenrek/rc/HEAD/info.html";
> +    license = with licenses; mit;
> +    maintainers = with maintainers; [ moody ];
> +    mainProgram = "rc";
> +    platforms = with platforms; all;

```suggestion
    license = licenses.mit;
    maintainers = with maintainers; [ moody ];
    mainProgram = "rc";
    platforms = platforms.all;
```
