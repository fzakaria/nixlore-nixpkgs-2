From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RetroArch UI missing icons / looks ugly
Date: Sun, 18 Dec 2022 12:30:13 +0000
Message-ID: <206696.c1356788260@nixpkgs.nixlore.dev>
In-Reply-To: <206696@nixpkgs.nixlore.dev>
References: <206696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206696#issuecomment-1356788260
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected, we don't ship assets at all since RetroArch itself can download the assets. Just run `Online Updater -> Update Assets` and the issue should be fixed.
