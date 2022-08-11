From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Thu, 11 Aug 2022 18:53:49 +0000
Message-ID: <185967.c1212369523@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1212369523
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussions on the matrix, I have discovered that firstly, the documentation of this package is wholly incorrect. Secondly, that this is a known issue with the interception-tools projects themselves. https://gitlab.com/interception/linux/tools/-/issues/58

What I have done to solve this, is simply refer to these binaries by their full paths.
