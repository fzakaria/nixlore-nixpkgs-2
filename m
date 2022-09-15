From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Thu, 15 Sep 2022 19:30:41 +0000
Message-ID: <140860.c1248523842@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-1248523842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that too can be seen in the code – it requires the trash protocol, which is provided by gvfs, to restore files: https://github.com/GNOME/glib/blob/d37beda25e5d7b93c06e214f967b5cb5254e535f/gio/gio-tool-trash.c#L258
