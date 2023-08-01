From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: allow disabling of tests
Date: Tue, 01 Aug 2023 07:08:21 +0000
Message-ID: <246408.c1659699851@nixpkgs.nixlore.dev>
In-Reply-To: <246408@nixpkgs.nixlore.dev>
References: <246408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246408#issuecomment-1659699851
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes:
```
pkgs.tpm2-tss.overrideAttrs(old: {
  doCheck = false;
})
```

Which I guess was the intent of @DarkKirb in https://github.com/NixOS/nixpkgs/pull/245332
