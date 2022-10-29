From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Sat, 29 Oct 2022 06:54:10 +0000
Message-ID: <196333.r1160934221@nixpkgs.nixlore.dev>
In-Reply-To: <196333@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#pullrequestreview-1160934221
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The first time I looked at this, it was not obvious that `PKG_CONFIG_FOR_BUILD` is set directly above the newly added code, and that it is autoconf/meson specific.
I now think this might be fine, but would give @Ericson2314 the last word (to change their mind or explain why this is still a bad idea)

Reviewed-by: yu-re-ka <yu-re-ka@users.noreply.github.com>
