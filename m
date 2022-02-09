From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimdot not displaying graph on darwin
Date: Wed, 09 Feb 2022 13:03:25 +0000
Message-ID: <158764.c1033738566@nixpkgs.nixlore.dev>
In-Reply-To: <158764@nixpkgs.nixlore.dev>
References: <158764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158764#issuecomment-1033738566
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My skimming of the format list makes me doubt that the current Darwin build supports any way of drawing that can create a window on macOS. Apparently the intent is to build X11 backend on Darwin, too, but something fails; maybe due to upstream changes. If there is ever a pull request that improves this on macOS while being an almost-no-op on Linux, I will be fine merging it. Maybe Nixpkgs Darwin maintenance team members know something about standard tricks on macOS, I myself have no idea.
