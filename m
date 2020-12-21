From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: init at 0.1.5
Date: Mon, 21 Dec 2020 09:37:13 +0000
Message-ID: <103754.c748875404@nixpkgs.nixlore.dev>
In-Reply-To: <103754@nixpkgs.nixlore.dev>
References: <103754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103754#issuecomment-748875404
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the extra flags to reduce size as requested.
Results:

```
before:
103.4 MB - waypoint
 45.4 MB - waypoint-entrypoint

after:
 90.7 MB - waypoint
 40.3 MB - waypoint-entrypoint
```

`waypoint init` and `waypoint build` still work on the waypoint-example projects (I tried `docker/static`)
