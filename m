From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeModulesClosure: fixup firmware extraction
Date: Thu, 27 Aug 2020 17:50:09 +0000
Message-ID: <96008.c682098374@nixpkgs.nixlore.dev>
In-Reply-To: <96008@nixpkgs.nixlore.dev>
References: <96008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96008#issuecomment-682098374
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitted the two commits, and rewrote the fix to use a `| grep -v` instead as discussed.
