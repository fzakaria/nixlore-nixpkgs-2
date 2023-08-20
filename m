From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Sun, 20 Aug 2023 22:46:35 +0000
Message-ID: <231673.c1685416331@nixpkgs.nixlore.dev>
In-Reply-To: <231673@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#issuecomment-1685416331
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this be backported into stable as well?

Once we get more experience with this running in production (or someone explicitly tries it in user ns contexts, to confirm it works "better" for their usecases and not synthetic ones), I would not be against backporting it.
