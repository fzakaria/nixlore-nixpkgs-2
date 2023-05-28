From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.36 installCheck uses LD_PRELOAD
Date: Sun, 28 May 2023 21:56:09 +0000
Message-ID: <176999.c1566277675@nixpkgs.nixlore.dev>
In-Reply-To: <176999@nixpkgs.nixlore.dev>
References: <176999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176999#issuecomment-1566277675
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos @wmertens @globin I'm closing this as a wontfix since the same failures were reported in #174934 and @primeos didn't seem to think that one was actionable--but I'm hoping one of you can object if you think I'm drawing the wrong conclusion. Happy to reopen if anyone yells.

In case it helps, while evaluating this I confirmed:
- the code introduced in the commit the OP linked is still  present upstream
- we haven't already disabled `t3701` or `t3904`
