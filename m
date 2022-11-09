From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File roller can't unzip rar files correctly
Date: Wed, 09 Nov 2022 13:49:58 +0000
Message-ID: <166241.c1308795167@nixpkgs.nixlore.dev>
In-Reply-To: <166241@nixpkgs.nixlore.dev>
References: <166241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166241#issuecomment-1308795167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is still a thing in FIle-Roller 43? I added a workaround for a bug in libarchive that produced huge files on extraction from RAR 5 files: https://gitlab.gnome.org/GNOME/file-roller/-/issues/46#note_1549341
