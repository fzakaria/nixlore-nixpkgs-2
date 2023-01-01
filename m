From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Sun, 01 Jan 2023 23:55:40 +0000
Message-ID: <202526.c1368568365@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1368568365
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the discussion, I see the following points:

- We lack a good set of benchmarks. :)
- It would be nice, if people could try the different settings for their own workloads.
- There is still a bit of 10+ years hardware in service that would be affected. The upgrade experience for those people would be poor.
- Forcing people to throw away hardware sucks for the environment. Giving people less efficient software also sucks for the environment.

Personally, I think one way forward would be:

Make different default optimization settings easy to try out (like @RaitoBezarius said). Otherwise, it's hard to get any data. Then make an informed decision based on that.
