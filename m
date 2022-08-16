From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cloudflare: 2.9.11 -> 2.9.12
Date: Tue, 16 Aug 2022 16:29:53 +0000
Message-ID: <186586.c1216872981@nixpkgs.nixlore.dev>
In-Reply-To: <186586@nixpkgs.nixlore.dev>
References: <186586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186586#issuecomment-1216872981
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault According to nixpkgs-review the package `cloudflare-dyndns` seems to be broken
```
[...]
       > Successfully built cloudflare-dyndns
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./cloudflare_dyndns-4.1-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement attrs<22.0.0,>=21.1.0 (from cloudflare-dyndns) (from versions: none)
       > ERROR: No matching distribution found for attrs<22.0.0,>=21.1.0
[...]
```
