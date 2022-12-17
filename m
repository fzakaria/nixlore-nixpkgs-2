From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] libnma: bug fix removing path from eap scheme
Date: Sat, 17 Dec 2022 06:19:19 +0000
Message-ID: <206488.c1356063196@nixpkgs.nixlore.dev>
In-Reply-To: <206488@nixpkgs.nixlore.dev>
References: <206488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206488#issuecomment-1356063196
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(NixOS 22.11 is affected because it also has libnma 1.10.4 and the regression is introduced in https://github.com/GNOME/libnma/commit/9166164387b0367becbe3400af696f925fef0ab1).
