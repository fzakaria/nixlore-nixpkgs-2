From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: Apply patch to fix build race condition
Date: Tue, 09 Nov 2021 10:37:28 +0000
Message-ID: <145177.c964022950@nixpkgs.nixlore.dev>
In-Reply-To: <145177@nixpkgs.nixlore.dev>
References: <145177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145177#issuecomment-964022950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stripLen` is 0 by default, try `extraPrefix = ""` so that `a/` and `b/` is prepended. (Do not forget to change the hash for TOFU.)
