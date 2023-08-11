From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute* should fail when `--replace` fails
Date: Fri, 11 Aug 2023 18:02:42 +0000
Message-ID: <248565.c1675173881@nixpkgs.nixlore.dev>
In-Reply-To: <248565@nixpkgs.nixlore.dev>
References: <248565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248565#issuecomment-1675173881
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`|| true` will only work if `substituteInPlace` will not stop on the first failed file and will return status after all substitutions attempted.
