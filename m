From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslink: init at 1.3
Date: Wed, 24 Feb 2021 22:12:07 +0000
Message-ID: <114281.rc582342171@nixpkgs.nixlore.dev>
In-Reply-To: <114281.patch.2e5fa27df940@nixpkgs.nixlore.dev>
References: <114281@nixpkgs.nixlore.dev> <114281.patch.2e5fa27df940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114281#discussion_r582342171
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mslink/default.nix b/pkgs/tools/misc/mslink/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    install -D mslink $out/bin/mslink
> +  '';
> +
> +  meta = with lib; {
> +    description = "Create Windows Shortcut Files (.LNK) without using Windows";
> +    homepage = "http://www.mamachine.org/mslink/index.en.html";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

see mslink.c file header "...either version 3 of the License, or (at your option) any later version."
