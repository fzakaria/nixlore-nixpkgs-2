From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Thu, 19 May 2022 06:57:55 +0000
Message-ID: <157129.c1131302386@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1131302386
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❯ nix log /nix/store/ya970amnnyl40vdfbm59wd5q19g9c34s-tinygo-0.23.0.drv | ix
> http://ix.io/3Y70
> ```



Thanks for testing. It looks like `buildGoModule` copy `vendor` directory  in `configurePhase`. I just moved the part of the code that edit these files on `darwin`.
