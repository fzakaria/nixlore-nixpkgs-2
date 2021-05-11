From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: 21.02.0 -> 21.05.0
Date: Tue, 11 May 2021 03:58:45 +0000
Message-ID: <117658.c837755389@nixpkgs.nixlore.dev>
In-Reply-To: <117658@nixpkgs.nixlore.dev>
References: <117658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117658#issuecomment-837755389
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to mention here that a further update to 21.05.0 will be necessary in order to unbreak poppler on Darwin: installing `poppler-glib` (a dependency of `gdal`, `postgis` and more) breaks due to https://gitlab.freedesktop.org/poppler/poppler/-/issues/1060, which I believe is fixed in 21.05.0 (or _possibly_ 21.04.0). Perhaps we can refresh this auto-generated PR and try again, unsure why the check status for related packages got stuck above?
