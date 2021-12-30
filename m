From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: fix aarch64 test
Date: Thu, 30 Dec 2021 06:39:30 +0000
Message-ID: <152422.r841725029@nixpkgs.nixlore.dev>
In-Reply-To: <152422@nixpkgs.nixlore.dev>
References: <152422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152422#pullrequestreview-841725029
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ah! ausyscall, right. Interesting that upstream basically hardcoded x86_64 syscall numbers but didn't bother with other archs, but I guess we can depend on audit for that...

LGTM, thanks!

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
