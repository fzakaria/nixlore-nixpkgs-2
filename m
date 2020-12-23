From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Wed, 23 Dec 2020 22:42:28 +0000
Message-ID: <107491.c750504978@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-750504978
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, with your above suggestion, what if one wants a file like
```ini
global=value

[global]
foo=10
```

This can't be encoded with
```nix
{
  global = "value";
  global.foo = 10;
}
```

Because that's invalid Nix

Or would that be invalid INI too?
