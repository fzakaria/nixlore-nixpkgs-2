From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 17:30:43 +0000
Message-ID: <225513.c1607920645@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1607920645
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me at the moment even when wrapped gks fails due to some qt mismatch;

Are you on NixOS? If not, your system may be picking up some unintended system libraries.

> however this error (as the one above) should only affect the window display

That's an essential part of its use. I only save at the end of investigations.
In addition, every package bundling binary JLLs will fail to work.
