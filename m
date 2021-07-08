From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 08 Jul 2021 17:39:50 +0000
Message-ID: <129506.c876623033@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-876623033
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Would it be possible to add https://github.com/NixOS/nixpkgs/pull/129675 here once it's merged? 2.13.93 introduced a regression for me that caused erroneous fonts to be displayed, I think it may be https://gitlab.freedesktop.org/fontconfig/fontconfig/-/merge_requests/181 which is included in 2.13.94, but I couldn't test that updating fontconfig solves my problem as it requires rebuilding a lot of stuff (and that's not feasible for me to do right now).
