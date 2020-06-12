From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit binaries are in p11-kit.dev
Date: Fri, 12 Jun 2020 23:00:10 +0000
Message-ID: <90156.c643514659@nixpkgs.nixlore.dev>
In-Reply-To: <90156@nixpkgs.nixlore.dev>
References: <90156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90156#issuecomment-643514659
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

p11-kit is a library as well, so it makes sense to have headers, library, and binaries in separate outputs.  I think we can fixed this by setting:

```
outputs = [ "bin" "out" "dev" ];
```

in the derivation.
