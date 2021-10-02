From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sat, 02 Oct 2021 21:12:27 +0000
Message-ID: <140317.c932821260@nixpkgs.nixlore.dev>
In-Reply-To: <140317@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#issuecomment-932821260
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simply omitted the `t-exec` tests (which I'd describe broadly as integration tests) from darwin because I don't think I'm ever going to get them to work there, and certainly not with the sandbox disabled. The targets I've kept enabled are just the other three under the `tests` target which don't seem to have very complex requirements.

It is very tempting to do the `preCheck`/`checkTarget` trick now you mention it. I think I didn't because I wanted to leave `preCheck` available for someone overriding the package to use.
