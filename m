From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timeline: crashes on file dialog
Date: Mon, 14 Mar 2022 16:22:47 +0000
Message-ID: <164127.c1067025050@nixpkgs.nixlore.dev>
In-Reply-To: <164127@nixpkgs.nixlore.dev>
References: <164127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164127#issuecomment-1067025050
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some resources i found related to the error message:

- https://stackoverflow.com/questions/28953925/glib-gio-error-no-gsettings-schemas-are-installed-on-the-system
- https://bbs.archlinux.org/viewtopic.php?id=249621
- https://github.com/jeffreywildman/homebrew-virt-manager/issues/168

timeline sources does not have schemas files.

maybe `XDG_DATA_DIRS` is not set correctly on your system

@jtojnar do you know how to fix this issue?
