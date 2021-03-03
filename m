From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Wed, 03 Mar 2021 23:17:00 +0000
Message-ID: <115016.c790142794@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790142794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Down to

```
          Outdated dependencies           
┏━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━┳━━━━━━━━┓
┃ Package             ┃ Current ┃ Wanted ┃
┡━━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━━╇━━━━━━━━┩
│ HAP-python          │ 3.1.0   │ 3.3.2  │
│ httplib2            │ 0.18.1  │ 0.19.0 │
│ pillow              │ 8.0.1   │ 8.1.1  │
│ py-cpuinfo          │ 5.0.0   │ 7.0.0  │
│ python-telegram-bot │ 13.0    │ 13.1   │
│ pytile              │ 5.1.1   │ 5.2.0  │
│ sentry-sdk          │ 0.19.5  │ 0.20.3 │
│ sqlalchemy          │ 1.3.20  │ 1.3.23 │
└─────────────────────┴─────────┴────────┘
```

Already in staging:
- httplib2
- pillow
- sqlalchemy
- py-cpuinfo
