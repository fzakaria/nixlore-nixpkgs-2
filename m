From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Mon, 03 Jul 2023 09:41:01 +0000
Message-ID: <240797.c1617734549@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1617734549
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A possible fix is to use find "$dir" -type d -name ".git" to filter directories. I believe this option/value is portable. This will only give readlink directory paths and avoid the very subtly error.

Sounds good, can you make a PR? This also means that probably the hash is now different.
