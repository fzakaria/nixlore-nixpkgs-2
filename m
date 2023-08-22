From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Tue, 22 Aug 2023 18:09:58 +0000
Message-ID: <241474.c1688682172@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#issuecomment-1688682172
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can put `export QT_QPA_PLATFORM=xcb` into .desktop

I believe it would be better to use the `makeWrapper` version I proposed in the review, as that would also work when running from the terminal.
