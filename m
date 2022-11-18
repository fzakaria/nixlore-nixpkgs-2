From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Fri, 18 Nov 2022 14:22:49 +0000
Message-ID: <195927.rc1026491408@nixpkgs.nixlore.dev>
In-Reply-To: <195927.patch.c8869d1377f3@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev> <195927.patch.c8869d1377f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#discussion_r1026491408
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -471,20 +471,9 @@ self: super: {
> [...]
> -      substituteInPlace plugin/himalaya.vim \
> -        --replace 'if !executable("himalaya")' 'if v:false'
> -    '';
> -    postFixup = ''
> -      mkdir -p $out/bin
> -      ln -s ${himalaya}/bin/himalaya $out/bin/himalaya
> -    '';
> -  };

any reasons why those were removed?
