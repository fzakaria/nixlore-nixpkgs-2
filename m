From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build2: 0.13.0 -> 0.14.0
Date: Sat, 23 Oct 2021 22:04:39 +0000
Message-ID: <142627.c950224052@nixpkgs.nixlore.dev>
In-Reply-To: <142627@nixpkgs.nixlore.dev>
References: <142627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142627#issuecomment-950224052
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I think I figured it out. I didn't specify `platforms` on some of the packages so hydraPlatforms is defaulting to linux only. Let me push a quick fix
