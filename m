From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Tue, 03 Nov 2020 19:44:45 +0000
Message-ID: <102622.c721338386@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-721338386
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this been verified to not introduce impurities in the profile dir? If not, please ensure that the profile does not capture any Nix store paths in a way that may allow them to become stale.
