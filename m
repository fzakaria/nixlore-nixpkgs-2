From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baobab: Fix missing icons on KDE
Date: Wed, 10 Jun 2020 09:34:53 +0000
Message-ID: <90030.c641880583@nixpkgs.nixlore.dev>
In-Reply-To: <90030@nixpkgs.nixlore.dev>
References: <90030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90030#issuecomment-641880583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, in case we really need the bitmap icons, they should be generated during build (using either Inkscape, or rsvg-convert), not included into the Nixpkgs repository.
