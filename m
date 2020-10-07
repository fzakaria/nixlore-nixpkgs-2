From: "ddennedy" <ddennedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: shotcut-19.12.31: 1 advisory [5.9]
Date: Wed, 07 Oct 2020 06:01:24 +0000
Message-ID: <99851.c704713202@nixpkgs.nixlore.dev>
In-Reply-To: <99851@nixpkgs.nixlore.dev>
References: <99851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99851#issuecomment-704713202
X-GitHub-Login: ddennedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can disable the upgrade prompt and corresponding Help menu item by defining `SHOTCUT_NOUPGRADE`, which you can by adding `DEFINES+=SHOTCUT_NOUPGRADE` to the qmake command line.
