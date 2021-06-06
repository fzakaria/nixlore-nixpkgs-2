From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.2.1 -> 0.6.6
Date: Sun, 06 Jun 2021 07:08:25 +0000
Message-ID: <125910.c855351097@nixpkgs.nixlore.dev>
In-Reply-To: <125910@nixpkgs.nixlore.dev>
References: <125910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125910#issuecomment-855351097
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    license = lib.licenses.gpl3;
```

This line (27) should be `lib.licenses.gpl3Only`.
