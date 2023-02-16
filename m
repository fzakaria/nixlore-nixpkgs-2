From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: fix xcursor not rendering
Date: Thu, 16 Feb 2023 17:14:32 +0000
Message-ID: <216576.c1433431515@nixpkgs.nixlore.dev>
In-Reply-To: <216576@nixpkgs.nixlore.dev>
References: <216576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216576#issuecomment-1433431515
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to declare argument `libxcb`... (Won't even build.)
Always build before publishing a PR. (that way you catch errors beforehand)
