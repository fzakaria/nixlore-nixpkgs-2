From: "cpakkala" <cpakkala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Sat, 21 Jan 2023 01:31:39 +0000
Message-ID: <177375.c1399130891@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1399130891
X-GitHub-Login: cpakkala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here.  Would love to be able to just do neovim.override({wrapRc = false; configure = {...}; }) as suggested, but it does not work for me: 

error: 'legacyWrapper' at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/applications/editors/neovim/utils.nix:151:27 called with unexpected argument 'wrapRc'

       at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/lib/customisation.nix:72:16:

           71|     let
           72|       result = f origArgs;
             |                ^
           73|
