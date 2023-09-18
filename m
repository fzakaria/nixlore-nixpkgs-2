From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Mon, 18 Sep 2023 05:56:13 +0000
Message-ID: <254798.c1722793908@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1722793908
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a mautrix-whatsapp bump here: https://github.com/NixOS/nixpkgs/pull/255504, not sure how I can check whether this is fixed by that PR?

Edit: looked into the upstream source, definitely not fixed by that PR. From what I can see mautrix-whatsapp uses libwebp in a vulnerable way. I'll try to work with upstream to get this resolved.
