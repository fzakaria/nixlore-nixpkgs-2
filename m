From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Fri, 26 Nov 2021 13:15:11 +0000
Message-ID: <138741.c979970726@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-979970726
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It was a bit unclear what values I should use if I want maximum interactive session responsiveness while not starving the build resources. Recommendations would have been nice.
> 
> From my personal experience `idle` for both `daemonCPUSchedPolicy` and `daemonIOSchedClass` works quite well for interactive systems.

#147497 suggests `idle` for desktop and portable computers.
