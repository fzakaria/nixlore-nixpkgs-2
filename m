From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: improve error messages for multi-title manual chapters
Date: Thu, 02 Feb 2023 21:52:24 +0000
Message-ID: <214263.c1414424255@nixpkgs.nixlore.dev>
In-Reply-To: <214263@nixpkgs.nixlore.dev>
References: <214263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214263#issuecomment-1414424255
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on second thought we've restored the full traceback print, since there may be a lot of useful information in there while nixos-render-docs isn't fully finished yet. it'll be followed by the nicer output though for legibitlity. at some point we may want to print this only in debug mode, but for now it seems like a good idea to always do it.
