From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs.pkgs.overrodeScope' examples do not work
Date: Mon, 12 Jul 2021 14:52:56 +0000
Message-ID: <130020.c878345395@nixpkgs.nixlore.dev>
In-Reply-To: <130020@nixpkgs.nixlore.dev>
References: <130020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130020#issuecomment-878345395
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `emacs.pkgs` still contains the old packages set after calling `overrideScope'`.
I don't know if that is the actual bug?
