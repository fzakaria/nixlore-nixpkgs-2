From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: avoid building under /tmp on darwin
Date: Fri, 14 Apr 2023 12:22:00 +0000
Message-ID: <226033.c1508421985@nixpkgs.nixlore.dev>
In-Reply-To: <226033@nixpkgs.nixlore.dev>
References: <226033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226033#issuecomment-1508421985
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only checked the workaround with all Qt 6.5.0 modules (except Qt WebEngine) on aarch64-darwin last night, and I _think_ it should apply to Qt 6.4.3 as well.

Since my machine is still rebuilding Qt WebEngine, I will now let ofborg do the work.
