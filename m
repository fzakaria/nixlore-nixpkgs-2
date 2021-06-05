From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: set isSystemUser
Date: Sat, 05 Jun 2021 02:41:08 +0000
Message-ID: <122812.c855170798@nixpkgs.nixlore.dev>
In-Reply-To: <122812@nixpkgs.nixlore.dev>
References: <122812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122812#issuecomment-855170798
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`StateDirectory` only takes relative paths, not absolutely. You are passing an absolute path to `StateDirectory`. Can you try again by with `StateDirectory = "jupyter";`?
