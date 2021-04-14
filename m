From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-web: unstable-2019-09-29 -> unstable-2021-04-10
Date: Wed, 14 Apr 2021 14:33:01 +0000
Message-ID: <119425.r635695239@nixpkgs.nixlore.dev>
In-Reply-To: <119425@nixpkgs.nixlore.dev>
References: <119425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119425#pullrequestreview-635695239
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, that does seem to be the best/cleanest way to do it. Looking at the mailman_web/settings/base.py there's a couple places where BASE_URL is used in other vars so as you said we can't set it in the webSettings.json or settings.py files. LGTM!

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
