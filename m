From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.3.1 -> 1.3.2
Date: Thu, 02 Mar 2023 11:48:44 +0000
Message-ID: <209062.c1451741372@nixpkgs.nixlore.dev>
In-Reply-To: <209062@nixpkgs.nixlore.dev>
References: <209062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209062#issuecomment-1451741372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> crucially this also means that we can't put the check into syncthingtray: how would it not know that it isn't the "correct" version?

That is correct indeed!

I think I will go with the suggestion on discourse - use the current `AUTOSTART_EXEC_PATH` cmake option, and put there simply `syncthingtray` - so that it will assume it's available in $PATH, and if any power user wishes to edit that, they can simply manually edit the desktop file.
