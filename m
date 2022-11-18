From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Fri, 18 Nov 2022 14:28:24 +0000
Message-ID: <195927.rc1026501231@nixpkgs.nixlore.dev>
In-Reply-To: <195927.rc1026491408@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev> <195927.rc1026491408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#discussion_r1026501231
X-GitHub-Login: toastal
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

Whatever the rewrite was when the repository migrated to the open SourceHut, these were no longer required. I just rebuilt my Vim config to double check and it appears to work for me without the lines still.
