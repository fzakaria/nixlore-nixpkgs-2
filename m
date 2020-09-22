From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t.py: init at 2020-04-11
Date: Tue, 22 Sep 2020 15:43:40 +0000
Message-ID: <98474.r493600518@nixpkgs.nixlore.dev>
In-Reply-To: <98474@nixpkgs.nixlore.dev>
References: <98474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98474#pullrequestreview-493600518
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just pass `buildPythonApplication` from `python3Packages` instead of the whole package set. This doesn't make a huge difference, but is more in line with other python applications in top level nixpkgs.
