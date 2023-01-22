From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.mozc fails to build due to Python 2 being marked insecure
Date: Sun, 22 Jan 2023 04:28:07 +0000
Message-ID: <210698.c1399402191@nixpkgs.nixlore.dev>
In-Reply-To: <210698@nixpkgs.nixlore.dev>
References: <210698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210698#issuecomment-1399402191
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara I'm not familiar with the development situation with fcitx, but it does seem that fcitx is [more or less superseded](https://github.com/fcitx/fcitx) by fcitx5 so that makes sense. Though for me fcitx builds fine and it's fcitx-engines.mozc that's broken, so perhaps it'd be more sensible to mark fcitx-engines.mozc (and any other input methods that are broken similarly) as deprecated/broken instead?
