From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow sandbox access to graphics drivers
Date: Sun, 27 Mar 2022 19:11:27 +0000
Message-ID: <165964.c1080000821@nixpkgs.nixlore.dev>
In-Reply-To: <165964@nixpkgs.nixlore.dev>
References: <165964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165964#issuecomment-1080000821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't implement the filesystem hierarchy standard, so yes, we need something different than most other distros. For inclusion of our paths I've just opened up https://bugzilla.mozilla.org/show_bug.cgi?id=1761692.
