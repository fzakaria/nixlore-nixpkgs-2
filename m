From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Tue, 14 Nov 2023 16:52:40 +0000
Message-ID: <256882.c1810683528@nixpkgs.nixlore.dev>
In-Reply-To: <256882@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#issuecomment-1810683528
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also regarding https://github.com/PolyMeilex/Neothesia/issues/77#issuecomment-1732568007, it looks like cosmic-text has since made a release

the cosmic-text dependency hasn't been updated to 0.10.0 though
```console
$ cargo tree --depth 1000 | nl | rg cosmic
   133	│   ├── cosmic-text v0.9.0
   276	│   │   ├── cosmic-text v0.9.0 (*)
   385	│   │   │   ├── cosmic-text v0.9.0 (*)
```
