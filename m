From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Thu, 21 Apr 2022 08:38:47 +0000
Message-ID: <169045.c1104880011@nixpkgs.nixlore.dev>
In-Reply-To: <169045@nixpkgs.nixlore.dev>
References: <169045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169045#issuecomment-1104880011
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zendo This is mostly correct. We have a manual packaging of the extension that overrides the automatic one. That one would require a separate manual update.

If you want though, you can try to remove it and see whether the automatically generated package for that extension works or can be made working with a few patches.
