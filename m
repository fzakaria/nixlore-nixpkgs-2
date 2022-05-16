From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giara fails to start: RuntimeError: could not create new GType: giara+giara_clamp+GiaraClamp (subclass of AdwClamp)
Date: Mon, 16 May 2022 19:04:38 +0000
Message-ID: <168842.c1128031152@nixpkgs.nixlore.dev>
In-Reply-To: <168842@nixpkgs.nixlore.dev>
References: <168842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168842#issuecomment-1128031152
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting and sorry for the answering delay.

I have looked into it and there is no easy fix for version 1.0 and version 1.0.1 requires a new dependency which is not yet in nixpkgs. I'll take a second look at it when time allows.
