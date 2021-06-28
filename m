From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemrb: vlc is only needed on mac
Date: Mon, 28 Jun 2021 01:18:11 +0000
Message-ID: <128276.c869266584@nixpkgs.nixlore.dev>
In-Reply-To: <128276@nixpkgs.nixlore.dev>
References: <128276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128276#issuecomment-869266584
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This should be moved to inputs.

No, because this isn't an optional feature - it's needed on Darwin and not on other platforms.
