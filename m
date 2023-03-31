From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 02:39:27 +0000
Message-ID: <224008.c1491212305@nixpkgs.nixlore.dev>
In-Reply-To: <224008@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#issuecomment-1491212305
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going to add this stuff to the package it really needs to work out of the box.

Ok then, I was actually thinking in the case that many completions would call this exact initialization logic.

A shell taking many seconds to boot is not very cool.
