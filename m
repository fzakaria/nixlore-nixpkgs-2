From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: 102.8.0-bb30 -> 102.12.0-bb37
Date: Wed, 05 Jul 2023 11:29:07 +0000
Message-ID: <241560.c1621570313@nixpkgs.nixlore.dev>
In-Reply-To: <241560@nixpkgs.nixlore.dev>
References: <241560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241560#issuecomment-1621570313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can update it to the versions released on [their website](https://www.betterbird.eu/downloads/index.php). 

> or else set `knownVulnerabilities` in the relevant branches (including unstable if applicable)?

No, we can't do that because it would remove the cache from cache.nixos.org and building thunderbird from source is not viable unless you have a high core server, essentially making it unusable for the average person.

---

@ofborg build betterbird-unwrapped
