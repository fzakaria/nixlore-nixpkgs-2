From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sat, 19 Jun 2021 15:04:24 +0000
Message-ID: <108063.c864418007@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-864418007
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. Yes, still work needs to be done on the styling. I'm not an expert at CSS, so if someone else would offer a hand, I'd be appreciative. I will, of course, keep working on it the best I can.

> existing tools we could just use

I'd prefer to use the same tool for the Nixpkgs and NixOS manuals. For the NixOS manual, it is not clear to me that we can "just" use mdbook. Since the manual is always built, it is important to keep the build time fast and closure-size small, which I doubt mdbook has as a requirement.
