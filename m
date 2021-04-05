From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 2.3.3 -> 2.3.4
Date: Mon, 05 Apr 2021 08:34:26 +0000
Message-ID: <118525.r627709736@nixpkgs.nixlore.dev>
In-Reply-To: <118525@nixpkgs.nixlore.dev>
References: <118525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118525#pullrequestreview-627709736
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118525#issuecomment-813274082)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118525]$ echo http://192.168.1.20:8123 | ./results/nuclei/bin/nuclei -t /home/fab/nixpkgs/home-assistant.yaml

                       __     _
     ____  __  _______/ /__  (_)
    / __ \/ / / / ___/ / _ \/ /
   / / / / /_/ / /__/ /  __/ /
  /_/ /_/\__,_/\___/_/\___/_/   v2.3.4

                projectdiscovery.io

[INF] Loading templates...
[INF] [home-assistant] Detect Home Assistant (@fabaff) [info]
[INF] Loading workflows...
[INF] Using 1 rules (1 templates, 0 workflows)
[2021-04-05 10:33:40] [home-assistant] [http] [info] http://192.168.1.20:8123
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
