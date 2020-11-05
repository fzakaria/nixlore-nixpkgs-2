From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] tmux: apply patch for CVE-2020-27347
Date: Thu, 05 Nov 2020 16:18:25 +0000
Message-ID: <102941.c722480551@nixpkgs.nixlore.dev>
In-Reply-To: <102941@nixpkgs.nixlore.dev>
References: <102941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102941#issuecomment-722480551
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master has already been updated in https://github.com/NixOS/nixpkgs/pull/102148, which I'm backporting to 20.09 in #102940. But 20.03 is on 3.0a, so we'd have to jump to 3.1c from there.

https://github.com/tmux/tmux/blob/master/CHANGES#L299-L446
