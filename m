From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Thu, 15 Jun 2023 05:16:22 +0000
Message-ID: <237714.c1592376451@nixpkgs.nixlore.dev>
In-Reply-To: <237714@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#issuecomment-1592376451
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I see this is: Nixpkgs shouldn't contain explicitly unmaintained software, but mature software that hasn't seen maintenance for a long time is a different beast.
This looks to me to be a useful peace of research software and should on that merit be allowed in.

What I think is problematic right now is the dependence on vendored libraries. I see those as a blocker to merge this PR.
