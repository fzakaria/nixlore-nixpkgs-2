From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 2.3.1 -> 2.3.2
Date: Wed, 24 Mar 2021 18:31:02 +0000
Message-ID: <117494.r620107870@nixpkgs.nixlore.dev>
In-Reply-To: <117494@nixpkgs.nixlore.dev>
References: <117494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117494#pullrequestreview-620107870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117494#issuecomment-806031617)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117494]$ echo http://192.168.1.20:8123 | ./results/nuclei/bin/nuclei -t /home/fab/nixpkgs/home-assistant.yaml

                       __     _
     ____  __  _______/ /__  (_)
    / __ \/ / / / ___/ / _ \/ /
   / / / / /_/ / /__/ /  __/ /
  /_/ /_/\__,_/\___/_/\___/_/   v2.3.2

                projectdiscovery.io

[INF] Loading templates...
[INF] [home-assistant] Detect Home Assistant (@fabaff) [info]
[INF] Loading workflows...
[INF] Using 1 rules (1 templates, 0 workflows)
[2021-03-24 19:30:18] [home-assistant] [http] [info] http://192.168.1.20:8123
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
