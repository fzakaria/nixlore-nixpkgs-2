From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell: Provide schema compiler path
Date: Fri, 11 Aug 2023 20:05:55 +0000
Message-ID: <247790.r1574305187@nixpkgs.nixlore.dev>
In-Reply-To: <247790@nixpkgs.nixlore.dev>
References: <247790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247790#pullrequestreview-1574305187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that without this patch, Just Perfection fails to install in GNOME Extension Manager, the following being logged in the journal:

> Error while installing just-perfection-desktop@just-perfection: Failed to execute child process “glib-compile-schemas” (No such file or directory)
