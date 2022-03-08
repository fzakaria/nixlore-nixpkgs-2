From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-build -A nixVersions.nix_2_6.aws-sdk-cpp
Date: Tue, 08 Mar 2022 13:11:15 +0000
Message-ID: <163313.c1061761078@nixpkgs.nixlore.dev>
In-Reply-To: <163313@nixpkgs.nixlore.dev>
References: <163313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163313#issuecomment-1061761078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it is only disabled for the nix version of aws-sdk-cpp which is way faster to build and which I only tested. On my machine under similar conditions it only took 1m52s which is quite fast and can be build on a lower powered machine.

```ShellSession
$ nix-build -A nixVersions.nix_2_6.aws-sdk-cpp
...
```

and I can finally build nix without requiring a big-parallel machine.
