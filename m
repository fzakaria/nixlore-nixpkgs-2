From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: 0.3.1 -> 0.3.10
Date: Mon, 22 Feb 2021 11:12:42 +0000
Message-ID: <113991.r595241416@nixpkgs.nixlore.dev>
In-Reply-To: <113991@nixpkgs.nixlore.dev>
References: <113991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113991#pullrequestreview-595241416
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113991#issuecomment-783294939)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113991]$ ./results/dockle/bin/dockle httpd:2.4
WARN    - CIS-DI-0001: Create a user for the container
        * Last user should not be root
INFO    - CIS-DI-0005: Enable Content trust for Docker
        * export DOCKER_CONTENT_TRUST=1 before docker pull/build
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
