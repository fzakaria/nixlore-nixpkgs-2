From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-rs: init at 0.1.4
Date: Tue, 28 Feb 2023 23:05:59 +0000
Message-ID: <218429.r1318803946@nixpkgs.nixlore.dev>
In-Reply-To: <218429@nixpkgs.nixlore.dev>
References: <218429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218429#pullrequestreview-1318803946
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/218429#issuecomment-1449061472)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-218429-1]$ ./results/speedtest-rs/bin/speedtest-rs 
Retrieving speedtest.net configuration...
Retrieving speedtest.net server list...
Testing from Hetzner Online GmbH (88.198.53.140)...
Selecting best server based on latency...
Hosted by Deutsche Telekom (Munich) [0.07 km]: 10.40 ms
Testing download speed........................................................^C
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
