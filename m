From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfrozen: init 1.1.1
Date: Sun, 16 Oct 2022 13:16:59 +0000
Message-ID: <196170.c1279968069@nixpkgs.nixlore.dev>
In-Reply-To: <196170@nixpkgs.nixlore.dev>
References: <196170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196170#issuecomment-1279968069
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A naive attempt runs into https://github.com/serge-sans-paille/frozen/pull/130#issuecomment-1163649783 for me.

My concern is that this being a header-only library, all the package is doing is copying a bunch of files and we have no assurance it works.
