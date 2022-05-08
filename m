From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoconf: build offline html documentation
Date: Sun, 08 May 2022 22:57:45 +0000
Message-ID: <172103.c1120501596@nixpkgs.nixlore.dev>
In-Reply-To: <172103@nixpkgs.nixlore.dev>
References: <172103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172103#issuecomment-1120501596
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had same concerns, but I built it this morning and it was okay. It rebuilt gcc and a lot of other stuff, hence staging.

Texinfo does not really add much of dependency -- it is written in perl, and autoconf already depends on perl.
