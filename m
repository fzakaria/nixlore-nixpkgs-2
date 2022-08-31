From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semgrep - additional platform support
Date: Wed, 31 Aug 2022 07:31:28 +0000
Message-ID: <188944.c1232568866@nixpkgs.nixlore.dev>
In-Reply-To: <188944@nixpkgs.nixlore.dev>
References: <188944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188944#issuecomment-1232568866
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ file artifacts/semgrep-core 
artifacts/semgrep-core: Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
```
The `*-osx.zip` release is still only x86_64 only. You could open an issue upstream asking them to also add their aarch64 releases if you need them.
