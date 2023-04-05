From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spotdl: 4.0.7 -> 4.1.3
Date: Wed, 05 Apr 2023 20:10:37 +0000
Message-ID: <224821.c1498069080@nixpkgs.nixlore.dev>
In-Reply-To: <224821@nixpkgs.nixlore.dev>
References: <224821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224821#issuecomment-1498069080
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment in the yt-dlp derivation applies to spotdl too:
```nix
  # The websites yt-dlp deals with are a very moving target. That means that
  # downloads break constantly. Because of that, updates should always be backported
  # to the latest stable release.
```
…and it is why I decided to go out and update spotdl in the first place. :P
