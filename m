From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Fri, 18 Mar 2022 02:38:59 +0000
Message-ID: <164157.c1071969633@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1071969633
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, `dbus` package is only used for the pkg-config file to find the `.service` file instalation path. Most GLib based apps have long since switched from libdbus to GDBus (which is part of Glib’s Gio library).
