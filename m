From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: use fonts from fira-mono
Date: Mon, 10 Apr 2023 09:01:30 +0000
Message-ID: <225545.c1501577961@nixpkgs.nixlore.dev>
In-Reply-To: <225545@nixpkgs.nixlore.dev>
References: <225545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225545#issuecomment-1501577961
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes more sense to cherry-pick this into #222714, as it is basically one change. As long as `fira` does contain the mono variants, there is an advantage in only depending on `fira`.
