From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 17:18:24 +0000
Message-ID: <241474.r1585926696@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#pullrequestreview-1585926696
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the `.desktop` file to actually work you could do something like this

```sh
substituteInPlace $out/share/applications/FlashPrint5.desktop \
        --replace 'Exec=/usr/share/FlashPrint5/FlashPrint' 'Exec=FlashPrint'
```
