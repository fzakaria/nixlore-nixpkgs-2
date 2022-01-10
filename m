From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: Remove networkmanager as an inkscape dependency
Date: Mon, 10 Jan 2022 15:37:23 +0000
Message-ID: <154286.c1009002842@nixpkgs.nixlore.dev>
In-Reply-To: <154286@nixpkgs.nixlore.dev>
References: <154286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154286#issuecomment-1009002842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib-networking is used for TLS (HTTPS) support, which was needed for OpenClipArt integration. But it looks like the feature might have been removed without a replacement: https://gitlab.com/inkscape/inkscape/-/issues/440
