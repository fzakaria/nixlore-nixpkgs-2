From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Tue, 25 Aug 2020 10:25:45 +0000
Message-ID: <96254.c679941195@nixpkgs.nixlore.dev>
In-Reply-To: <96254@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#issuecomment-679941195
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd like to see automatic (streaming) output to the logger from `.succeed` and related functions, which would remove the need for most of these log statements (and generally make test development easier in some cases)

(not saying that's needed for this PR, of course)
