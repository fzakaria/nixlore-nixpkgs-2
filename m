From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 22 Dec 2022 02:01:29 +0000
Message-ID: <207135.c1362300165@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1362300165
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a ~third~ second commit on my machine, bumping the GCC version to 12, and `icu`, `dejagnu` and `protobuf` all build well. So I guess the bootstrap files won't need updating very soon.

Also, the bootstrap version of GCC is already at 9.3.0 after #151399.
