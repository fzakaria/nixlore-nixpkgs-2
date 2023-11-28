From: "lgoette" <lgoette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Cannot connect to system-wide pulseaudio after activating new NixOS system configuration
Date: Tue, 28 Nov 2023 15:59:35 +0000
Message-ID: <114399.c1830151078@nixpkgs.nixlore.dev>
In-Reply-To: <114399@nixpkgs.nixlore.dev>
References: <114399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114399#issuecomment-1830151078
X-GitHub-Login: lgoette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im so glad I found this thread. I was searching a long time for the reason why my services that use pulse try the nonSystemwide method when systemWide is active. I was at the point where I noticed it breaks on rebuilding and restarting the daemon fixes it. I never found the thing, the startscript of the daemon changes. This is exactly it! I just opened a pullrequest :)
