From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: include svt-av1 in small variant
Date: Sun, 23 Jul 2023 21:35:36 +0000
Message-ID: <243551.c1646965174@nixpkgs.nixlore.dev>
In-Reply-To: <243551@nixpkgs.nixlore.dev>
References: <243551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243551#issuecomment-1646965174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to know what the closure size delta is though.

before:
```
 ➜ nix path-info -Sh ./result-bin
/nix/store/n6qkjm9x0r6k3fxalzcpf3jpa60mr77c-ffmpeg-5.1.3-bin     574.6M
```

after
```
 ➜ nix path-info -Sh ./result-bin
/nix/store/qmihimgph30d9dcrpnk8sl6bkqpwmxzk-ffmpeg-5.1.3-bin     584.4M
```
