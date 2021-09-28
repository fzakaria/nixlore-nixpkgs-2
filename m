From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3c: unconditionally drop -Werror (fix gcc-11 build)
Date: Tue, 28 Sep 2021 17:51:07 +0000
Message-ID: <139748.c929488560@nixpkgs.nixlore.dev>
In-Reply-To: <139748@nixpkgs.nixlore.dev>
References: <139748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139748#issuecomment-929488560
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

py3c is the kind of software where I kind of understand upstream setting `-Werror` and upstream seems to have fixes for this already, e.g. https://github.com/encukou/py3c/commit/4879a81af38780ab42327dc32981a4f864a3c208

That is to say: I forgot I contributed and "maintain" this and if you think disabling `-Werror` is better than taking patches from upstream, which we will have to drop on the next release, I will merge this. I just wanted to bring up the alternative.
