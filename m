From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: Add to top-level
Date: Tue, 24 Jan 2023 11:56:02 +0000
Message-ID: <212414.c1401817545@nixpkgs.nixlore.dev>
In-Reply-To: <212414@nixpkgs.nixlore.dev>
References: <212414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212414#issuecomment-1401817545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the motivation to add this to the top-level?

An increasing amount of packages are being added to the top-level I've been noticing. This is really problematic, as it significantly increases the risk of mixing Python versions. A very good reason is IMO needed to add this to the top-level.
