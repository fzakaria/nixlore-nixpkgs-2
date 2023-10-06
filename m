From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect failing to build with clang 16
Date: Fri, 06 Oct 2023 22:12:32 +0000
Message-ID: <259156.c1751454945@nixpkgs.nixlore.dev>
In-Reply-To: <259156@nixpkgs.nixlore.dev>
References: <259156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259156#issuecomment-1751454945
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the architectures individually then combining the dylibs with `lipo`. Even the standalone arm64 one doesn’t work.
