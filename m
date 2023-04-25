From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling: rename to darwin.darling-sandbox to avoid confusion with darling
Date: Tue, 25 Apr 2023 13:51:51 +0000
Message-ID: <228113.c1521828065@nixpkgs.nixlore.dev>
In-Reply-To: <228113@nixpkgs.nixlore.dev>
References: <228113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228113#issuecomment-1521828065
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found something mysterious on my machine: removing that line from `darwin.darling-sandbox` doesn't break `darwin.dtrace`:

```
  cp libsystem_sandbox.dylib $out/lib/
```

So is the package only served as headers (so that `darwin.darling-headers` make more sense)? Or does it have something to do with the Nix sandboxing?
