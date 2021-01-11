From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5 not overridable
Date: Mon, 11 Jan 2021 07:32:44 +0000
Message-ID: <108992.c757675697@nixpkgs.nixlore.dev>
In-Reply-To: <108992@nixpkgs.nixlore.dev>
References: <108992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108992#issuecomment-757675697
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change that would allow something like that is currently in staging https://github.com/NixOS/nixpkgs/pull/102168.
```
final: prev: {
  plasma5Packages = super.plasma5Packages.overrideScope' (self: super: {
    ...
  });
}
