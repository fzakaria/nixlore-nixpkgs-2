From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2023-03-13T19-46-17Z -> 2023-03-24T21-41-23Z
Date: Mon, 03 Apr 2023 18:17:59 +0000
Message-ID: <223855.c1494771549@nixpkgs.nixlore.dev>
In-Reply-To: <223855@nixpkgs.nixlore.dev>
References: <223855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223855#issuecomment-1494771549
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim If we backport this to 22.11 we will brake existing installations as minio changed their storage formate in an incompatible way with no migration path. See https://github.com/NixOS/nixpkgs/issues/199318 for details.

Maybe we could just mark the 22.11 version as insecure or broken to make users aware of the issue.
