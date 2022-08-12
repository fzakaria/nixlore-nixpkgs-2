From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python310Packages.pysigma: 0.7.3 -> 0.8.1
Date: Fri, 12 Aug 2022 00:37:12 +0000
Message-ID: <186144.c1212620982@nixpkgs.nixlore.dev>
In-Reply-To: <186144@nixpkgs.nixlore.dev>
References: <186144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186144#issuecomment-1212620982
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the failures look like this:
```
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.9-pysigma-pipeline-windows-1.0.0.drv-0/source/dist /private/tmp/nix-build-python3.9-pysigma-pipeline-windows-1.0.0.drv-0/source
       > Processing ./pysigma_pipeline_windows-1.0.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement pysigma<0.8.0,>=0.7.2 (from pysigma-pipeline-windows) (from versions: none)
       > ERROR: No matching distribution found for pysigma<0.8.0,>=0.7.2
```
