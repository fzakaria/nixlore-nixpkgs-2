From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-cli: 0.9.1 -> 0.9.3; python3Packages.jsonpath-ng: fix build
Date: Mon, 12 Apr 2021 15:08:27 +0000
Message-ID: <119231.r633655064@nixpkgs.nixlore.dev>
In-Reply-To: <119231@nixpkgs.nixlore.dev>
References: <119231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119231#pullrequestreview-633655064
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119231#issuecomment-817885336)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119231]$ ./results/home-assistant-cli/bin/hass-cli -s http://192.168.112.20:8123 --token eyJ0e...d4fM info
BASE_URL                    LOCATION    REQUIRES_API_PASSWORD    VERSION
http://192.168.112.20:8123  Home        True                     2021.4.0
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
