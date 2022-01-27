From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.37 -> 0.39
Date: Thu, 27 Jan 2022 20:12:02 +0000
Message-ID: <152044.c1023599306@nixpkgs.nixlore.dev>
In-Reply-To: <152044@nixpkgs.nixlore.dev>
References: <152044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152044#issuecomment-1023599306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pulse was not the only removed option:

```
meson.build:4:0: ERROR: Unknown options: "celt051"
```

https://gitlab.freedesktop.org/spice/spice-gtk/-/commit/6e9d8cfc02873ec970f6f36be0f5d2705850d021
