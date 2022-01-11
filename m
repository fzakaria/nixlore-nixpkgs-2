From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashfocus not building: pyyaml<6.0,>=5.1
Date: Tue, 11 Jan 2022 05:30:59 +0000
Message-ID: <154342.c1009613426@nixpkgs.nixlore.dev>
In-Reply-To: <154342@nixpkgs.nixlore.dev>
References: <154342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154342#issuecomment-1009613426
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a similar bug dependent on PyYaml.
```
error: builder for '/nix/store/1xqknnky3j7l44a2lqnimx18iayl74pp-python3.9-kaptan-0.5.12.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'kaptan-0.5.12.dist-info/top_level.txt'
       > adding 'kaptan-0.5.12.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/kaptan-0.5.12/dist /build/kaptan-0.5.12
       > Processing ./kaptan-0.5.12-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement PyYAML<6,>=3.13 (from kaptan) (from versions: none)
       > ERROR: No matching distribution found for PyYAML<6,>=3.13
       For full logs, run 'nix log /nix/store/1xqknnky3j7l44a2lqnimx18iayl74pp-python3.9-kaptan-0.5.12.drv'.
       ```
