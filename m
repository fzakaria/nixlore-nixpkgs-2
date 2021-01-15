From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 15 Jan 2021 17:07:30 +0000
Message-ID: <108063.c761064801@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-761064801
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it have to be that minimal? Won’t Python or Perl or at least C++ deps be in the closure anyway?

So far the executable is just a thin wrapper around `cmark-gfm` library, which does not look too scary to me. From what I see is that ryantm's solution gives us a lot of freedom regarding styling (css & html), which is probably what we need.
