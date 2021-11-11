From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05 without linux5.15] Kernels 2021-11-06
Date: Thu, 11 Nov 2021 11:51:06 +0000
Message-ID: <145358.c966240046@nixpkgs.nixlore.dev>
In-Reply-To: <145358@nixpkgs.nixlore.dev>
References: <145358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145358#issuecomment-966240046
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will break the `linuxPackages_hardened` build without #141681 / 2590f714c826c4a8975c3ba3e91acab4988928b3
