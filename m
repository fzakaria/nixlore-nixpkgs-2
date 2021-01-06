From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bladerf fails to build
Date: Wed, 06 Jan 2021 19:06:09 +0000
Message-ID: <108585.c755530748@nixpkgs.nixlore.dev>
In-Reply-To: <108585@nixpkgs.nixlore.dev>
References: <108585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108585#issuecomment-755530748
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iblech, maybe also add `NIX_CFLAGS_COMPILE = [ "-Wno-error" ];`. This options is meant for development where there is control over the compiler, but in nixpkgs we want to update gcc without breaking half the packages due to warnings.
