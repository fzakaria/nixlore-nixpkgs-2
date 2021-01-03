From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switching users doesn't work since staging merge
Date: Sun, 03 Jan 2021 14:10:56 +0000
Message-ID: <108313.c753623339@nixpkgs.nixlore.dev>
In-Reply-To: <108313@nixpkgs.nixlore.dev>
References: <108313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108313#issuecomment-753623339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pam was upgraded #107185. Could you rebuild and test without that commit?

Indeed, reverting d703c1ef25775dbe94e9120fe988db24c2df48c3 fixes the problem
