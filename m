From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Shortcuts failed to find desktop file due to wrong letter cases
Date: Mon, 07 Jun 2021 08:28:15 +0000
Message-ID: <125592.c855720056@nixpkgs.nixlore.dev>
In-Reply-To: <125592@nixpkgs.nixlore.dev>
References: <125592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125592#issuecomment-855720056
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion 

I checked https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#file-naming, section `File naming`, the only content related to letter cases is this:

> The name of the desktop entry should follow the "reverse DNS" convention: it should start with a reversed DNS domain name controlled by the author of the application, in lower case. 

Note that it is `SHOULD` but not `MUST`. Seems file name starting with upper case is not encouraged, but not quite an error.
I'll submit a PR to rename it. But I still don't think KDE's current behavior is "correct".
