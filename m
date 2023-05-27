From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome SIGTRAP when a window is moved in the activities view
Date: Sat, 27 May 2023 11:46:37 +0000
Message-ID: <234408.c1565367811@nixpkgs.nixlore.dev>
In-Reply-To: <234408@nixpkgs.nixlore.dev>
References: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408#issuecomment-1565367811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. The underlying error is “BadCursor (invalid Cursor parameter)”.

According to https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/411#note_266927, it can happen when you use a custom icon theme that lacks `dnd-none` icon.
