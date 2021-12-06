From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 20:36:06 +0000
Message-ID: <148479.c987187099@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-987187099
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/6fg7rfwsimhm4s62jfabx3f8xk449qyw-source.drv':
         specified: sha256-gy+YiYhgBO9eoEBP0PmteVjfaJWWIa/Ye9tvJG1b6aw=
            got:    sha256-ihKhbKG1WUZ7fDWQIIrl3mKjowxWvkemte3MPGO2Z/Y=
```

After fixing that:

```
patching sources
cp: missing destination file operand after 'dep/include'
Try 'cp --help' for more information.
```

How exactly are you testing this package?
