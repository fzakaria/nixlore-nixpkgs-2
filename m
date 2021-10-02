From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sat, 02 Oct 2021 22:46:32 +0000
Message-ID: <140317.c932830052@nixpkgs.nixlore.dev>
In-Reply-To: <140317@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#issuecomment-932830052
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to using the `preCheck`/`checkTarget` approach - only downside is it does appear they are order sensitive for some reason, which means `t-exec` has to come first, resulting in a slightly ugly expression.

If anyone doesn't like it, take a look at the pre-force-push version and see if you prefer it :shrug:
