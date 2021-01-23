From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sat, 23 Jan 2021 16:57:57 +0000
Message-ID: <110545.c766140950@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766140950
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a little bit more progress with `spacegun`. The missing global dependency: `node-gyp-build` was added.

Now still facing a TypeScript compilation error:

```
ERROR in [at-loader] ./src/file-loading.ts:7:5 
    TS2322: Type 'string | object | undefined' is not assignable to type 'object'.
  Type 'undefined' is not assignable to type 'object'.
```
