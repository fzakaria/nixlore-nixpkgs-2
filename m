From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythia: add fixDarwinDylibNames
Date: Thu, 18 Aug 2022 23:19:07 +0000
Message-ID: <187356.c1220068937@nixpkgs.nixlore.dev>
In-Reply-To: <187356@nixpkgs.nixlore.dev>
References: <187356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187356#issuecomment-1220068937
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ otool -l results/pythia/lib/libpythia8.dylib
...
Load command 3
          cmd LC_ID_DYLIB
      cmdsize 104
         name /nix/store/h1cpg7srr7zfygz3rqzg04xvndw8y5vj-pythia-8.307/lib/libpythia8.dylib (offset 24)
   time stamp 1 Wed Dec 31 21:00:01 1969
      current version 0.0.0
compatibility version 0.0.0
...
```
