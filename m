From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Wed, 06 Jan 2021 23:50:57 +0000
Message-ID: <108602.c755784118@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755784118
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Disabled stripping, its not useful on the 6600+ python files and takes >2 minutes on my 6C/12T desktop.
> 
> Please revert that. The terminal spam is fixed by #108081 which I am now merging.

It still iterates over the whole package, which is part of the issue. Not sure why we should keep stripping enabled.
