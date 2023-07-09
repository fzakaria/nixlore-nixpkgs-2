From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Sun, 09 Jul 2023 17:11:14 +0000
Message-ID: <241870.c1627775252@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1627775252
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it *have* to change configureFlags? Won't that cause a rebuild of groff and therefore almost anything with man pages? It seems like groff should be respecting locale settings.
