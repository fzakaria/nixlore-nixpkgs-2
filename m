From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zhixi: init at 2.1.3.1
Date: Tue, 03 Oct 2023 10:09:33 +0000
Message-ID: <258760.c1744649248@nixpkgs.nixlore.dev>
In-Reply-To: <258760@nixpkgs.nixlore.dev>
References: <258760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258760#issuecomment-1744649248
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please ignore update notice from the app, as it will wrongly download Windows prebuilt binary.
> 
> Maybe it would be good with some way of making users aware of this (somehow)?

Maybe by adding `lib.warn` to print a warning to stdout?
