From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 2.8.4 -> 2.8.11
Date: Sun, 18 Jul 2021 15:15:38 +0000
Message-ID: <130525.c882072381@nixpkgs.nixlore.dev>
In-Reply-To: <130525@nixpkgs.nixlore.dev>
References: <130525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130525#issuecomment-882072381
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might also be missing a few dependencies, `microsoft_gsl` and `rlottie`, but it builds without them.

tdesktop has patched bundled rlottie, so it's not a good idea to package upstream rlottie and use as build input for telegram
