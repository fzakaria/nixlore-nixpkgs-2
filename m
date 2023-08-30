From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Wed, 30 Aug 2023 02:33:50 +0000
Message-ID: <252023.c1698400048@nixpkgs.nixlore.dev>
In-Reply-To: <252023@nixpkgs.nixlore.dev>
References: <252023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252023#issuecomment-1698400048
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a patch for it yet, but adding -D_FORTIFY_SOURCE=0 to this list gets it to build.

https://github.com/baloo/tpm2-pytss/blob/89a24a0e2f02b51cb989e17df0b3229576730778/setup.py#L187
