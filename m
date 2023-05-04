From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Codeowners errors
Date: Thu, 04 May 2023 21:09:45 +0000
Message-ID: <217312.rc1185519706@nixpkgs.nixlore.dev>
In-Reply-To: <217312.patch.faf6d2813174@nixpkgs.nixlore.dev>
References: <217312@nixpkgs.nixlore.dev> <217312.patch.faf6d2813174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217312#discussion_r1185519706
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -134,7 +134,7 @@
>  /pkgs/development/ruby-modules      @marsam
>  
>  # Rust
> -/pkgs/development/compilers/rust @Mic92 @LnL7 @zowoq @winterqt @figsoda
> +/pkgs/development/compilers/rust @Mic92 @zowoq @winterqt @figsoda

I'm surprised that @LnL7 doesn't have write access. Should we grant that instead of removing here?
