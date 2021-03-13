From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Sat, 13 Mar 2021 19:39:09 +0000
Message-ID: <113222.c798773722@nixpkgs.nixlore.dev>
In-Reply-To: <113222@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#issuecomment-798773722
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. I see an error in the patch hash. Even after fixing it it stills fails for me maybe 
```
error: hash mismatch in fixed-output derivation '/nix/store/kfif8wpcay72q3byqqm0x8v8y2rm7rq9-5244e1498574983322be97925e1ff7ebe456d974.patch.drv':
         specified: sha256-5LuJ/C7VRcg1ndBmplCCxrVo3YVXl30HKnU+4dfPbMU=
            got:    sha256-hbqbgBmuewOhtx0na2tmFa5W128ZrBvDcyPme/mRzlI=
```
which is weird since the env-locale change should fix that :s I will try after a reboot.
