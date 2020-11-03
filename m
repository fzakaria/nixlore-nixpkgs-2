From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 22:04:45 +0000
Message-ID: <99968.c721398364@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-721398364
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did, I was asking more about how this should be exposed in nixpkgs.

Ah, I see. My uneducated opinion is that it would be nice to have the "just works" (FHS) option as the default, with the option to chose the plain version. If its possible to detect broken behavior in the FHS version, you could print a warning and suggest that uses switch to the plain version. If that is not possible its maybe better to keep the plain version as the default now.

But I'm really not very qualified to comment on this :)
