From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Thu, 07 Apr 2022 20:44:37 +0000
Message-ID: <167025.c1092184257@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1092184257
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd really like to get #158175 fixed, but I'm not sure how feasible that is

The upstream fix was released, for all programs bundling their own version of electron I guess we'll have to wait until new versions get released containing the corresponding electron versions.
[The fix](https://github.com/electron/electron/pull/33499) is in `electron_17`: [17.3.1](https://github.com/electron/electron/releases/tag/v17.3.1)
`electron_18`: [18.0.1](https://github.com/electron/electron/releases/tag/v18.0.1)
but not backported to `electron_16` yet.
