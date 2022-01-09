From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbc: enable threads and switch to openblas
Date: Sun, 09 Jan 2022 21:54:19 +0000
Message-ID: <154160.c1008431064@nixpkgs.nixlore.dev>
In-Reply-To: <154160@nixpkgs.nixlore.dev>
References: <154160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154160#issuecomment-1008431064
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks tensorflow-lite.

abseil-cpp doesn’t have a stable API and upgrades are not, in general, expected to just work. We should split the derivation into multiple versions.
