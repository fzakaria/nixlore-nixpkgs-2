From: "tchinmai7" <tchinmai7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Sun, 08 Oct 2023 00:35:49 +0000
Message-ID: <256548.c1751876809@nixpkgs.nixlore.dev>
In-Reply-To: <256548@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#issuecomment-1751876809
X-GitHub-Login: tchinmai7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there seems to be a hash mismatch
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/5jfxd5dwmbi61jkn3js1h2cv4mwpxiyy-source.drv':
>          specified: sha256-BsStTOuMercplx+g+egjiBjCKf5UFCDLGqGVo6i5yKQ=
>             got:    sha256-VXOMyYM4jS3gYxm3WiKw3uKeC535ppd9iHumPiupGbc=
> error: 1 dependencies of derivation '/nix/store/zlp98m9lzsrgn3swsljc51v3jcbck0b3-goodhosts-1.1.1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/qyyrbk98p6f5n09anz90rsr8jql5qv9f-review-shell.drv' failed to build
> ```

forgot about it - fixed now
