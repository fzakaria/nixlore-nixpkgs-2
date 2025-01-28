From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Tue, 28 Jan 2025 14:26:11 +0000
Message-ID: <235147.c2619154517@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2619154517
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] By running them as the same user, however, we also allow escalation from Pixelfed to `nginx`, and I think we should avoid that.

Agreed. And we don't want to do that. Pixelfed runs fine with just the patch from above https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2266176071 and without running it as the same user.
