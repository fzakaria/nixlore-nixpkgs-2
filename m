From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect failing to build with clang 16
Date: Sat, 07 Oct 2023 02:46:34 +0000
Message-ID: <259156.c1751572901@nixpkgs.nixlore.dev>
In-Reply-To: <259156@nixpkgs.nixlore.dev>
References: <259156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259156#issuecomment-1751572901
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was strange. If I used the arm64e one, the error was that it was missing a dylib for arm64. If I used the arm64 one, the error was that it was missing one for `''`.
