From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Fri, 04 Feb 2022 23:21:00 +0000
Message-ID: <154158.c1030424704@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#issuecomment-1030424704
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibmm-2.4` refers to ABI version. And yeah, it needs to be found using `pkg-config`.

As mentioned on matrix, you will want to patch https://github.com/Audio4Linux/JDSP4Linux/blob/66b7cb5340ed85b09a5ae6e6b7f0bf379b8d8ada/src/src.pro#L177, ideally send a PR like https://github.com/jamulussoftware/jamulus/pull/247 upstream.
