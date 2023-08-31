From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redisinsight: init at 2.30.0
Date: Thu, 31 Aug 2023 16:57:13 +0000
Message-ID: <252557.c1701419051@nixpkgs.nixlore.dev>
In-Reply-To: <252557@nixpkgs.nixlore.dev>
References: <252557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252557#issuecomment-1701419051
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've narrowed it down to the `__dirname` variable being set incorrectly, and I *think* a patch will solve the issue but not 100%.
