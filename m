From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: limit parallelism to 4 cores to be improve stability, formatting
Date: Wed, 05 Jul 2023 12:26:15 +0000
Message-ID: <241184.c1621655551@nixpkgs.nixlore.dev>
In-Reply-To: <241184@nixpkgs.nixlore.dev>
References: <241184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241184#issuecomment-1621655551
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have we checked if there's an upper limit of CPU cores we can use safely? Running the entire test-suite single-threaded is pretty painful.

Also, is there an upstream issue tracking this problem? If not, one should probably be filed.
