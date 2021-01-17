From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: Fix hash for 3.33
Date: Sun, 17 Jan 2021 13:41:18 +0000
Message-ID: <109547.c761814485@nixpkgs.nixlore.dev>
In-Reply-To: <109547@nixpkgs.nixlore.dev>
References: <109547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109547#issuecomment-761814485
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms ignoresdarwin so the failure reported by sandro2000 is of no importance. I think darwin requires to pass some additionnal buildInputs to work but it's best left to someone actually running ns-3 than darwin. Merging. And thnaks for quickfix.
