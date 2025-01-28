From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: Chromium headless-shell at stable (110.0.5481.77)
Date: Tue, 28 Jan 2025 15:26:51 +0000
Message-ID: <216085.c2619325453@nixpkgs.nixlore.dev>
In-Reply-To: <216085@nixpkgs.nixlore.dev>
References: <216085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216085#issuecomment-2619325453
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, nixpkgs nixos-24.11 broke playwright recently between

```
    'github:NixOS/nixpkgs/e24b4c09e963677b1beea49d411cd315a024ad3a?narHash=sha256-puPDoVKxkuNmYIGMpMQiK8bEjaACcCksolsG36gdaNQ%3D' (2025-01-15)
  → 'github:NixOS/nixpkgs/4e96537f163fad24ed9eb317798a79afc85b51b7?narHash=sha256-GFzPxJzTd1rPIVD4IW%2BGwJlyGwBDV1Tj5FLYwDQQ9sM%3D' (2025-01-26)
```

https://github.com/Thymis-io/thymis/actions/runs/13013583171/job/36297072719?pr=271
