From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-bin` build failure on x86_64-linux as of `e29253ad`
Date: Wed, 06 Apr 2022 02:44:02 +0000
Message-ID: <167442.c1089700908@nixpkgs.nixlore.dev>
In-Reply-To: <167442@nixpkgs.nixlore.dev>
References: <167442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167442#issuecomment-1089700908
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is an issue with the tensorflow-estimator version:
```
ERROR: Could not find a version that satisfies the requirement tensorflow-estimator<2.8,~=2.7.0rc0 (from tensorflow-cpu) (from versions: none)
[397](https://github.com/samuela/nixpkgs-upkeep/runs/5842880089?check_suite_focus=true#step:11:397)
ERROR: No matching distribution found for tensorflow-estimator<2.8,~=2.7.0rc0
[398](https://github.com/samuela/nixpkgs-upkeep/runs/5842880089?check_suite_focus=true#step:11:398)
```
