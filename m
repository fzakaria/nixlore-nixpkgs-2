From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: don't mess with `pname` and phase out use of `name`
Date: Tue, 07 Jun 2022 22:25:01 +0000
Message-ID: <176792.c1149233045@nixpkgs.nixlore.dev>
In-Reply-To: <176792@nixpkgs.nixlore.dev>
References: <176792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176792#issuecomment-1149233045
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this change I ran:
```shell
nix build -f . perlPackages.ack
```

Built for me without issue on `aarch64-darwin` (though of course it took a while).
