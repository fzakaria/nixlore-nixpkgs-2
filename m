From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Thu, 13 Oct 2022 21:55:46 +0000
Message-ID: <151347.c1278217978@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-1278217978
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have several examples of non deterministic haskell builds. I'm not sure if this is due to the issues mentioned here or another issue.
The same derivation can sometimes fail with: `This package indirectly depends on multiple versions of the same package`
... and other times start to compile.
 Examples (scroll down on the page to see logs of different build attempts):
   - https://hercules-ci.com/accounts/github/nix-community/derivations/%2Fnix%2Fstore%2F3sa49km4yyymq0yapjqh1bcr5nzm2ri0-cereal-0.5.8.3.drv/log?via-job=a234c94f-10ef-423d-8d81-2127a5a7d58a
   - https://hercules-ci.com/accounts/github/nix-community/derivations/%2Fnix%2Fstore%2F2rvn2ijrhzvk32vzmr5ljxvk84w7xnw2-cartel-0.18.0.2.drv/log?via-job=743d44a4-190b-4a0c-9f51-24bc708ed18a
   - https://hercules-ci.com/accounts/github/nix-community/derivations/%2Fnix%2Fstore%2F0yd5jgjx61q0jghdg3xr1jndw7bchgkm-SHA-1.6.4.4.drv/log?via-job=743d44a4-190b-4a0c-9f51-24bc708ed18a
   
Please let me know in case I should open a new issue to track this.
