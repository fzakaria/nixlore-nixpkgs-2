From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: patch for CVE-2022-0905, CVE-2022-1058
Date: Mon, 04 Apr 2022 16:18:29 +0000
Message-ID: <167142.c1087756257@nixpkgs.nixlore.dev>
In-Reply-To: <167142@nixpkgs.nixlore.dev>
References: <167142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167142#issuecomment-1087756257
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also include the following, as these patches also belong to security issues from other 1.16.x releases: 
```
# https://github.com/go-gitea/gitea/pull/18979
(fetchpatch {
      url = "https://github.com/go-gitea/gitea/commit/87f8d37be5cf98b6bcdbe68a2ff749a14fb50278.patch";
      sha256 = "1xp2qc684vndvvicnzfs0ksdrb62l0m6wh1gwrxjb3l8ym322m53";
    })
# https://github.com/go-gitea/gitea/pull/19072
(fetchpatch {
      url = "https://github.com/go-gitea/gitea/commit/99861e3e067ae5bd80ce6b647cf9ace08556725b.patch";
      sha256 = "1hpis1y07xl9clp6p12z0l132kkyvbmw9s77xsp3fdlxvkhs9biw";
    })
# https://github.com/go-gitea/gitea/pull/17688
(fetchpatch {
      url = "https://github.com/go-gitea/gitea/commit/1cb649525d9e81027fdaa00d93b81fc3f06ec311.patch";
      sha256 = "1k09icffghaf4ncwg2hj7mbhkwg9zgdbfv20hwgfddf0p1yxffl4";
    })
# https://github.com/go-gitea/gitea/pull/19124
(fetchpatch {
      url = "https://github.com/go-gitea/gitea/commit/d21b7fd3af2bd9081c704c9dcfe7a6f0831ddedd.patch";
      sha256 = "1dj9rf5f4qj47cjl2kkjqfb5ffxl3ys8i7w715r2adcx15cgwiga";
    })
```
