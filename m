From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-gc-hook: mark as broken on Darwin
Date: Wed, 09 Nov 2022 00:27:36 +0000
Message-ID: <200272.c1308024054@nixpkgs.nixlore.dev>
In-Reply-To: <200272@nixpkgs.nixlore.dev>
References: <200272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200272#issuecomment-1308024054
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll update the metadata. Note that your fix is incorrect as you edited an automatically generated file (as is stated at the top), so the change would soon be reverted. Instead you would need to edit the configuration and regenerate the file afterwards, as described in `HACKING.md` in the same directory.
