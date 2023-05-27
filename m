From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Sat, 27 May 2023 21:27:33 +0000
Message-ID: <172583.c1565691548@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1565691548
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any workarounds to this, as in examples of how to do RTE-like expansions. I need some to expand a HOME variable in commandline arguments for a program (otherwise it won't know where to put the files because it doesn't read those variables by itself, unfortunately)
