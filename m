From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Tue, 13 Apr 2021 21:16:47 +0000
Message-ID: <119351.rc612782315@nixpkgs.nixlore.dev>
In-Reply-To: <119351.rc612657161@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.rc612657161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612782315
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,159 @@
> [...]
> +    version = buildVersion;
> +
> +    src = fetchurl {
> +      url = downloadUrl;
> +      sha256 = archSha256;
> +    };
> +
> +    dontStrip = true;

It's from this commit: https://github.com/NixOS/nixpkgs/commit/d619f0ef6d8495b52472c35e571f7b28ed728659

Here they mention it's important for pre-built binary.
https://github.com/NixOS/nixpkgs/issues/15969#issuecomment-223715827

I don't know why this is needed. I just copied the code from version 3 and adapted for 4.
