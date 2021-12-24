From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.12.4 -> 2021.12.5
Date: Fri, 24 Dec 2021 12:03:29 +0000
Message-ID: <151936.c1000811958@nixpkgs.nixlore.dev>
In-Reply-To: <151936@nixpkgs.nixlore.dev>
References: <151936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151936#issuecomment-1000811958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
homeassistant/components/august/manifest.json
5:  "requirements": ["yalexs==1.1.13"],
```

```
❯ nix-instantiate --eval --strict --attr python3Packages.yalexs.version
"1.1.15"
```

1971949910733daabb431c78bbde3e6b0408a50d
