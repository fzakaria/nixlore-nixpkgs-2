From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Mon, 22 Jan 2024 18:06:34 +0000
Message-ID: <250627.c1904536872@nixpkgs.nixlore.dev>
In-Reply-To: <250627@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#issuecomment-1904536872
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: this is currently non-deterministic, as the css generator is using glob for including files, which is non-deterministic by default.
I'll look into it.
https://github.com/Dyalog/ride/blob/master/style/layout.less
