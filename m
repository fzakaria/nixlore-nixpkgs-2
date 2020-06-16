From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libqmi: 1.24.12 -> 1.25.900
Date: Tue, 16 Jun 2020 14:54:52 +0000
Message-ID: <90607.c644817383@nixpkgs.nixlore.dev>
In-Reply-To: <90607@nixpkgs.nixlore.dev>
References: <90607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90607#issuecomment-644817383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a release candidate for 1.26 but there are no breaking changes according to announcements:

* https://lists.freedesktop.org/archives/libqmi-devel/2020-May/003321.html
* https://lists.freedesktop.org/archives/libqmi-devel/2020-May/003322.html

There is a now a gobject-introspection support we might want to enable, and a new libqrtr-glib library (Linux ≥ 4.7), which is probably not suitable for enabling yet.
