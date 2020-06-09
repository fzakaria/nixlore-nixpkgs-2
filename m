From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python does not build on macOS with current staging
Date: Tue, 09 Jun 2020 17:17:22 +0000
Message-ID: <89912.c641457362@nixpkgs.nixlore.dev>
In-Reply-To: <89912@nixpkgs.nixlore.dev>
References: <89912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89912#issuecomment-641457362
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One part got reverted, the other significant part is behind a switch, which is put to false for `python3Minimal`.

If you take staging (where it failed), and you would set `python3 = python37`, does it build then?
