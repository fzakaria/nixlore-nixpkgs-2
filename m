From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: init at nightly-2020-11-30
Date: Tue, 01 Dec 2020 18:23:42 +0000
Message-ID: <105433.c736734097@nixpkgs.nixlore.dev>
In-Reply-To: <105433@nixpkgs.nixlore.dev>
References: <105433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105433#issuecomment-736734097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Fixed your comments. I don't have any Darwin machines available on my end, is there any easy way to test?

I normally would fix such packages but alsalib is not available on darwin. If upstream does not support it either change platforms to linux only, otherwise mark it broken on darwin for now.
