From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: 0.8.3 -> 0.8.4
Date: Mon, 23 Nov 2020 22:05:43 +0000
Message-ID: <104037.c732453112@nixpkgs.nixlore.dev>
In-Reply-To: <104037@nixpkgs.nixlore.dev>
References: <104037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104037#issuecomment-732453112
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

futimes/utimensat require the 10.13 SDK. Should probably not block this update since the SDK update is long pending and this has been broken for a while :/ https://github.com/NixOS/nixpkgs/issues/101229
