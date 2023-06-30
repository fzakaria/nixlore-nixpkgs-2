From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: --add-rpath instead of --set-rpath
Date: Fri, 30 Jun 2023 18:31:11 +0000
Message-ID: <240773.c1615043905@nixpkgs.nixlore.dev>
In-Reply-To: <240773@nixpkgs.nixlore.dev>
References: <240773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240773#issuecomment-1615043905
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we have 537 occurrences of `--set-rpath` in nixpkgs :frowning_face: 

Some of those are part of `--set-rpath $(patchelf --print-rpath)`, which is okay, but most of them are probably causing problems similar to this one.  Ugh.
