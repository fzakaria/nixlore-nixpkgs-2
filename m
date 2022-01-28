From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pontos: 22.1.1 -> 22.1.3
Date: Fri, 28 Jan 2022 17:47:17 +0000
Message-ID: <157144.r866473360@nixpkgs.nixlore.dev>
In-Reply-To: <157144@nixpkgs.nixlore.dev>
References: <157144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157144#pullrequestreview-866473360
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails
```
error: builder for '/nix/store/71sn13gs72zwacf5dv0ymvkc9xaxhksn-python3.10-pontos-22.1.3.drv' failed with exit code 1;
       last 10 log lines:
       >   Stored in directory: /build/pip-ephem-wheel-cache-04qahg1k/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
       > Successfully built pontos
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./pontos-22.1.3-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement packaging<21.0,>=20.3 (from pontos) (from versions: none)
       > ERROR: No matching distribution found for packaging<21.0,>=20.3
       ```
