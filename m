From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glob-cpp: init at 0.0.1
Date: Sat, 17 Dec 2022 20:20:44 +0000
Message-ID: <206482.c1356458120@nixpkgs.nixlore.dev>
In-Reply-To: <206482@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482#issuecomment-1356458120
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolute failure. Most certainly because PackageProject explicitly invokes git and tries to download things.
