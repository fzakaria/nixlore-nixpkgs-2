From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr4_x.runtime.cpp: fix build error due to sourceRoot missing source prefix
Date: Thu, 27 Oct 2022 04:47:56 +0000
Message-ID: <198002.c1292994307@nixpkgs.nixlore.dev>
In-Reply-To: <198002@nixpkgs.nixlore.dev>
References: <198002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198002#issuecomment-1292994307
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please specify in the commit message that the source root fix only affects the runtime, and not the main antlr packages themselves?

(Unless you think the commit message is fine as-is, in which case, we can leave it. I figured I'd bring it up, though.)

LGTM otherwise, though.

~~Also: ideally we'd have some convention for `antlr-4.x`-like specifiers in commit messages (since we use underscores for these usually), but since we don't, I suppose it's good enough in terms of clarity.~~
