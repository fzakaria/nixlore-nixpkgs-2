From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Mon, 07 Dec 2020 07:59:04 +0000
Message-ID: <105783.c739743564@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739743564
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS is all about symlinks, actually copying an executable is rare. So there is a difference here.

The firefox runtime is somewhat special in this regard (for "security" reasons). You can read up on that [here](https://github.com/NixOS/nixpkgs/pull/57554) and the why the alternative approach was shot down [here](https://github.com/NixOS/nixpkgs/pull/58195).

edit: ah I think you already read it ;-)
