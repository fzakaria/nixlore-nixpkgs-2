From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librime: 1.7.3 -> 1.8.3
Date: Thu, 26 Jan 2023 02:53:41 +0000
Message-ID: <212696.c1404503951@nixpkgs.nixlore.dev>
In-Reply-To: <212696@nixpkgs.nixlore.dev>
References: <212696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212696#issuecomment-1404503951
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review rev HEAD`

```
1 package failed to build:
fcitx-engines.rime

5 packages built:
brise fcitx5-rime ibus-engines.rime librime rime-data
```

fcitx (version 4) is deprecated and fcitx-engines.rime is not maintained any longer. Therefore, it is not a big deal for this failure.
