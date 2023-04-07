From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: unstable-2022-04-04 -> unstable-2022-12-01
Date: Fri, 07 Apr 2023 23:37:40 +0000
Message-ID: <217636.c1500723539@nixpkgs.nixlore.dev>
In-Reply-To: <217636@nixpkgs.nixlore.dev>
References: <217636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217636#issuecomment-1500723539
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hub version` prints out this:
```
git version 2.40.0
hub version 2.14.2
```

but the test expects it to report `hub version unstable-2022-12-01`. Not sure what the best fix is here.
