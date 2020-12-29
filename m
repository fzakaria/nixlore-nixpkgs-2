From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Tue, 29 Dec 2020 03:27:42 +0000
Message-ID: <90272.c751933411@nixpkgs.nixlore.dev>
In-Reply-To: <90272@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#issuecomment-751933411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 90272` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- printrun

  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/Printrun-2.0.0rc6/dist /build/Printrun-2.0.0rc6
  Processing ./Printrun-2.0.0rc6-cp36-cp36m-linux_x86_64.whl
  Requirement already satisfied: appdirs>=1.4.0 in /nix/store/svy5cp8xbbszaqc5hxm7hm4fkqcmj64z-python3.6-appdirs-1.4.4/lib/python3.6/site-packages (from Printrun==2.0.0rc6) (1.4.4)
  Requirement already satisfied: numpy>=1.8.2 in /nix/store/4j9h59l2716jvsfhrd0js51cp85q2pcx-python3.6-numpy-1.19.4/lib/python3.6/site-packages (from Printrun==2.0.0rc6) (1.19.4)
  Requirement already satisfied: psutil>=2.1 in /nix/store/mbfdg4clj0j5brjd7yjp0kz79913qfwy-python3.6-psutil-5.7.3/lib/python3.6/site-packages (from Printrun==2.0.0rc6) (5.7.3)
  ERROR: Could not find a version that satisfies the requirement cairocffi (from printrun)
  ERROR: No matching distribution found for cairocffi
cannot build derivation '/nix/store/wjyyvqxkhn3718sg2z2zgf0imdcxsp0z-env.drv': 1 dependencies couldn't be built
