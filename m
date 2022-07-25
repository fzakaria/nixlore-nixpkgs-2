From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapyrtlsdr: Fix build on Darwin
Date: Mon, 25 Jul 2022 02:34:37 +0000
Message-ID: <182763.c1193490123@nixpkgs.nixlore.dev>
In-Reply-To: <182763@nixpkgs.nixlore.dev>
References: <182763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182763#issuecomment-1193490123
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hah, I actually thought doing it all in one might have been poor form and it would have made the PR unnecessarily harder to review :P

It depends on the circumstances, really. Since these changes all revolve around the same package, and they're all self-contained within their own commits, this would be an example of a change that you can include alongside a bump -- just like how I included my overlay-style `mkDerivation` changes.
