From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.gitlab: 3.18.0 -> 3.19.0
Date: Mon, 14 Nov 2022 20:29:06 +0000
Message-ID: <200642.c1314340929@nixpkgs.nixlore.dev>
In-Reply-To: <200642@nixpkgs.nixlore.dev>
References: <200642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200642#issuecomment-1314340929
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as gitlab can be auto-updated I'm fine with keeping it around. That was the point of removing weird packages; to help with the automation.

It won't work with the update script like the other 140 providers do so I don't see any difference between this and when we removed teleport: https://github.com/NixOS/nixpkgs/pull/155959
