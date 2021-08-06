From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: increase silent timeout to 14400s (4h)
Date: Fri, 06 Aug 2021 22:55:09 +0000
Message-ID: <129273.c894555906@nixpkgs.nixlore.dev>
In-Reply-To: <129273@nixpkgs.nixlore.dev>
References: <129273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129273#issuecomment-894555906
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg meta eval fails with
```
evaluation aborted with the following error message: 'Failed to evaluate firefox-unwrapped-89.0.2: «unknown-meta»: has an invalid meta attrset:
         - key 'maxSilent' is unrecognized; expected one of: 
        ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'insecure', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'mainProgram', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'unfree', 'unsupported', 'updateWalker', 'version']'
 ```
