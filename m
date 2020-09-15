From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom can not delete files
Date: Tue, 15 Sep 2020 20:24:10 +0000
Message-ID: <97233.c692959014@nixpkgs.nixlore.dev>
In-Reply-To: <97233@nixpkgs.nixlore.dev>
References: <97233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97233#issuecomment-692959014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try installing `glib` globally. That contains `gio trash` command, which is `gvfs-trash`’s successor and most programs support it. Not sure about Atom though.
