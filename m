From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram client (tdesktop) shows most text in monospace
Date: Fri, 09 Jul 2021 15:57:14 +0000
Message-ID: <129733.c877287221@nixpkgs.nixlore.dev>
In-Reply-To: <129733@nixpkgs.nixlore.dev>
References: <129733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129733#issuecomment-877287221
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some upstream issues for telegram-desktop about its font handling. It hardcodes Open Sans (`opensans-ttf`) and there is no way to change it. Previously it would fall back to the system sans-serif font if Open Sans is not present, seems like it no longer does that. This could be related to the recent fontconfig update: #129724
