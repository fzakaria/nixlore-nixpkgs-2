From: "Tienisto" <Tienisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.9.1 -> 1.10.0
Date: Wed, 07 Jun 2023 08:38:36 +0000
Message-ID: <236345.c1580207290@nixpkgs.nixlore.dev>
In-Reply-To: <236345@nixpkgs.nixlore.dev>
References: <236345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236345#issuecomment-1580207290
X-GitHub-Login: Tienisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, since `v1.10.0`, LocalSend also provides `.tar.gz` and `.deb` binaries.

Since those are more lightweight, maybe we can use them instead?

I recently migrated the flatpak to use `.tar.gz`: https://github.com/flathub/org.localsend.localsend_app
