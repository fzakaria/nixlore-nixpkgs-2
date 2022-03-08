From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Tue, 08 Mar 2022 19:43:53 +0000
Message-ID: <162535.c1062138238@nixpkgs.nixlore.dev>
In-Reply-To: <162535@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#issuecomment-1062138238
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably good to do the same for the corosync package. Also inheriting it is a bit more flexible.

```
  passthru.tests = {
    inherit (nixosTests) pacemaker
  };
```
