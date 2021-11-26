From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marp: update to 1.4.2
Date: Fri, 26 Nov 2021 11:49:21 +0000
Message-ID: <147311.rc757439780@nixpkgs.nixlore.dev>
In-Reply-To: <147311.patch.ff5c1610eff3@nixpkgs.nixlore.dev>
References: <147311@nixpkgs.nixlore.dev> <147311.patch.ff5c1610eff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147311#discussion_r757439780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/marp/default.nix b/pkgs/applications/office/marp/default.nix
> @@ -1,37 +1,34 @@
> [...]
>    meta = with lib; {
> -    description = "Markdown presentation writer, powered by Electron";
> -    homepage = "https://yhatt.github.io/marp/";
> +    description = "CLI interface for Marp and Marpit based converters";
> +    homepage = "https://marp.app/";
>      license = licenses.mit;
> -    maintainers = [ maintainers.puffnfresh ];
> +    maintainers = [ maintainers.puffnfresh maintainers.kvark ];

```suggestion
    maintainers = with maintainers; [ puffnfresh kvark ];
```
We can also do that to make it a little bit nicer.
