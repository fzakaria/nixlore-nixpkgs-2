From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mooSpace: init at unstable-2020-06-10
Date: Sat, 22 Aug 2020 11:29:41 +0000
Message-ID: <89960.c678629232@nixpkgs.nixlore.dev>
In-Reply-To: <89960@nixpkgs.nixlore.dev>
References: <89960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89960#issuecomment-678629232
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this throws a build-error for me:
```
error: build of '/nix/store/6fghh94p7gbmcds5h6s64anishxnnjks-mooSpace-unstable-2020-06-10.drv' on 'ssh://nix@prism.r' failed: builder for '/nix/store/6fghh94p7gbmcds5h6s64anishxnnjks-mooSpace-unstable-2020-06-10.drv' failed with exit code 2
builder for '/nix/store/6fghh94p7gbmcds5h6s64anishxnnjks-mooSpace-unstable-2020-06-10.drv' failed with exit code 1; last 10 log lines:
  
                  end L5 typeAnnotation (duration : 0.0187311)
  
          end prepare (duration : 0.0754521)
  
  end generateCode (duration : 0.429573)
  /nix/store/1ar9gcmvikdk1wij0cw4fnwvl5i07ag1-binutils-2.31.1/bin/ld: cannot find -lasound
  collect2: error: ld returned 1 exit status
  make: *** [Makefile:105: mooSpace] Error 1
  builder for '/nix/store/6fghh94p7gbmcds5h6s64anishxnnjks-mooSpace-unstable-2020-06-10.drv' failed with exit code 2
cannot build derivation '/nix/store/3h5rnhlsnnxswjq1qzxgyhd6rx2caqx5-env.drv': 1 dependencies couldn't be built
```
