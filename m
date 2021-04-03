From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx & yuzu-{mainline,early-access}: bump
Date: Sat, 03 Apr 2021 13:45:27 +0000
Message-ID: <117995.c812867549@nixpkgs.nixlore.dev>
In-Reply-To: <117995@nixpkgs.nixlore.dev>
References: <117995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117995#issuecomment-812867549
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones this appears to be the bit that's causing the failure:
> 
> ```
> hash mismatch in fixed-output derivation '/nix/store/6sr30cjk2ckbfj11fx2vvw2fnmizv6vw-source':
>   wanted: sha256:11y8pc1snnsyx2rpdyzaai8vc2mmscsnmcaj5465anii2w13pi8l
>   got:    sha256:0smrx05xxr4b96i8bw6n6pynkl9r21ydfvpjdzxkr9amin20r54y
> ```

Not sure why I wasn't able to reproduce this, but it should be fixed now. ofborg also seems to succeed, so should be good to merge.
