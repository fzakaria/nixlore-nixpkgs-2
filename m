From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.10_=E2=86=92_2.9.12?=
Date: Thu, 13 May 2021 17:08:28 +0000
Message-ID: <122851.c840700125@nixpkgs.nixlore.dev>
In-Reply-To: <122851@nixpkgs.nixlore.dev>
References: <122851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122851#issuecomment-840700125
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pkg-config` and dropping the `--with-libxml-prefix` configure flag will trigger this branch using `pkg-config`:

https://github.com/GNOME/libxslt/blob/v1.1.34/configure.ac#L533-L542

That is much better but I still do not understand what triggered the issue with `xml2-config` and if other packages can suffer from it.

There is weird `print` on this line https://github.com/GNOME/libxslt/blob/v1.1.34/configure.ac#L549 but that worked before so :woman_shrugging:
