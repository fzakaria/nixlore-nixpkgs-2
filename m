From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic-prebuild: Export static libc, libm, libdl as well
Date: Wed, 05 Jan 2022 07:14:03 +0000
Message-ID: <153571.c1005437406@nixpkgs.nixlore.dev>
In-Reply-To: <153571@nixpkgs.nixlore.dev>
References: <153571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153571#issuecomment-1005437406
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
, enableStatic ? stdenvNoCC.hostPlatform.isStatic
, enableShared ? !stdenvNoCC.hostPlatform.isStatic
```
at the top would be good
