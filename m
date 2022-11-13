From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LD_PRELOAD mimalloc in musl native stdenv
Date: Sun, 13 Nov 2022 14:46:42 +0000
Message-ID: <192281.c1312747876@nixpkgs.nixlore.dev>
In-Reply-To: <192281@nixpkgs.nixlore.dev>
References: <192281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192281#issuecomment-1312747876
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

conflicts are resolved and many special cases dropped by unsetting LD_PRELOAD for the duration of checkPhase
