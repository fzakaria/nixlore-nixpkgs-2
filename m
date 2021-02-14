From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 20:52:36 +0000
Message-ID: <113153.c778840148@nixpkgs.nixlore.dev>
In-Reply-To: <113153@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778840148
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think this is a good idea. Without this, it was at least possible to add multiple disabled files containing spaces in `preCheck`. With this we are out of luck.
