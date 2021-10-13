From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: fix failing autoPatchelfHook
Date: Wed, 13 Oct 2021 22:53:33 +0000
Message-ID: <141577.c942777769@nixpkgs.nixlore.dev>
In-Reply-To: <141577@nixpkgs.nixlore.dev>
References: <141577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141577#issuecomment-942777769
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi: See <https://github.com/NixOS/nixpkgs/pull/140564>. `liblttng-ust.so` had a major update in its so version from `0` to `1`. This might fix the build but this seems a risky move as the lib author mentioned this `.1` update was binary incompatible with previous `.0`.
