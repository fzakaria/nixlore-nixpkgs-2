From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: pass always -B and -L together to avoid mixing parts of libc
Date: Thu, 03 Feb 2022 22:30:17 +0000
Message-ID: <158047.c1029462041@nixpkgs.nixlore.dev>
In-Reply-To: <158047@nixpkgs.nixlore.dev>
References: <158047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158047#issuecomment-1029462041
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `-L` in a second missing place. And now `-rpath` for both libcs is being injected and breaking bianries.
