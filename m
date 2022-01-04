From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix darwin build
Date: Tue, 04 Jan 2022 00:19:05 +0000
Message-ID: <153412.c1004442901@nixpkgs.nixlore.dev>
In-Reply-To: <153412@nixpkgs.nixlore.dev>
References: <153412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153412#issuecomment-1004442901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant upstream change: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/4265

Guess it needs a framework listed here:

https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.31/gdk/quartz/meson.build#L47-52
