From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] coreutils: 9.0 -> 9.1
Date: Fri, 29 Apr 2022 16:57:09 +0000
Message-ID: <169046.r958007005@nixpkgs.nixlore.dev>
In-Reply-To: <169046@nixpkgs.nixlore.dev>
References: <169046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169046#pullrequestreview-958007005
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested some scripts that exercise a fair bit of coreutils on x86_64-linux.  I also verified that cat does indeed use copy_file_range, as promised, which was a nice speedup for my scripts that make big disk images. :)

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
