From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: init at 2.5.3
Date: Thu, 16 Feb 2023 15:34:04 +0000
Message-ID: <216604.c1433279272@nixpkgs.nixlore.dev>
In-Reply-To: <216604@nixpkgs.nixlore.dev>
References: <216604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216604#issuecomment-1433279272
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dirname` lies in `ps2pdf`, `ps2pdf14` and `ps2pdfwr`. Run the result with `env -i` and you will find `dirname` missing.

Yes this should be handled in `ghostscript` package, let me remove it and pr ghostscript later.
