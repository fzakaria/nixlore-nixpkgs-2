From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Sat, 20 Feb 2021 10:45:09 +0000
Message-ID: <113390.c782604503@nixpkgs.nixlore.dev>
In-Reply-To: <113390@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#issuecomment-782604503
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more forensic archaeology confirmed that both those substitutions are historical cruft, and can safely be removed. So I removed them.
If `fricas` is still broken, I'll take a closer look at that.
