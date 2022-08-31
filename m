From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Wed, 31 Aug 2022 19:59:34 +0000
Message-ID: <189043.c1233362849@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1233362849
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing that this is in https://github.com/NixOS/nix/blob/ddb82ffda993d237d62d59578f7808a9d98c77fe/scripts/install-multi-user.sh#L866-L889 (though I suppose it could be other Nix invocations in the file).
> 
> @samuela Does this location look right to you?

Yup, found it in that other repo!  Thanks.

@samuela , do you happen to have any context logs from around the warning, to help me narrow down which of the script actions is happening when the warning is produced?

Thanks!
