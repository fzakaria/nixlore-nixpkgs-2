From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Sat, 30 Apr 2022 23:36:55 +0000
Message-ID: <170828.c1114072538@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1114072538
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> p.s. do you have the sandbox enabled & what os version are you running? I'm running 12.3.1.

@risicle I'm using `nix-darwin`, so I have sandbox enabled in this way:

```
nix = {
  useSandbox = true;
}
```

in my `~/.nixpkgs/darwin-configuration.nix` file.

I'm running `12.4 Beta (21F5058e)`, so that may cause some different outcomes as well.
