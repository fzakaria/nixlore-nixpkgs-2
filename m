From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.full: unlink qmake6
Date: Mon, 11 Mar 2024 18:00:39 +0000
Message-ID: <239973.c1989104652@nixpkgs.nixlore.dev>
In-Reply-To: <239973@nixpkgs.nixlore.dev>
References: <239973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239973#issuecomment-1989104652
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Was there a reason for applying this only to `qt6.full`?
The original [downstream project that failed to build](https://github.com/KDAB/cxx-qt/issues/590#issuecomment-1609112190) before this patch, now builds with `qt6.full`, but fails to build with the very same old issue when building with `qt6.qtbase + qt6.qtdeclarative`.

Shouldn't we apply this `postBuild` step for `qt6.qtbase` as well?
