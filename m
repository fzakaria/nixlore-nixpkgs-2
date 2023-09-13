From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Wed, 13 Sep 2023 06:04:16 +0000
Message-ID: <254798.c1716998998@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1716998998
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think one way you could check for vendored webp is with nix-locate, searching for libwebp.so

Thanks, that's indeed useful! I think the most common case though would be bundling the code and linking statically with the lib, which wouldn't necessarily be found by this - but maybe I'm just too pessimistic :)

EDIT: added the ones you found to the tracking in the issue's first comment so we don't lose track of it.
