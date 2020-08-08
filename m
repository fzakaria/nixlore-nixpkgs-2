From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Sat, 08 Aug 2020 16:09:09 +0000
Message-ID: <94930.c670945691@nixpkgs.nixlore.dev>
In-Reply-To: <94930@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#issuecomment-670945691
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it rebased.

It was indeed required to explicit CMAKE flags.
I'll put it in buildInputs as well.

@idontgetoutmuch if I remember correctly there is a `isPy3` attribute passed to buildPythonPackage, and one can set the attribute `disabled`.
I've looked at nixpkgs manual and did not find info about that, it must be missing.

EDIT: Ah got it https://github.com/NixOS/nixpkgs/blob/1a0abf7757300d95534a6651304a19d6f00cec3c/pkgs/development/interpreters/python/default.nix#L32
