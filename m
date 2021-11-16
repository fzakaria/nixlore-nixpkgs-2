From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch-kde-qt.sh: use mirrorlist files to get sha256 sums
Date: Tue, 16 Nov 2021 17:29:51 +0000
Message-ID: <141876.c970500216@nixpkgs.nixlore.dev>
In-Reply-To: <141876@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876#issuecomment-970500216
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE doesn't provide the mirrorlist files anymore in a way that wget can find them. Please make separate scripts for Qt and KDE so we can continue to download KDE sources.
