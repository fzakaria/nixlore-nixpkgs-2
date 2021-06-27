From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab.enable causes `PostgreSQL >=12 is required to run GitLab 14.`
Date: Sun, 27 Jun 2021 14:14:19 +0000
Message-ID: <128304.c869170658@nixpkgs.nixlore.dev>
In-Reply-To: <128304@nixpkgs.nixlore.dev>
References: <128304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128304#issuecomment-869170658
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your response. I was not aware of system.stateVersion. I'll close this issue.

After the commit hit unstable, `nixos-rebuild switch --upgrade` now fails with an assertion failure, and I no longer get (security) updates for my other packages until I migrate postgresql, is that just the risk of using unstable, or should it not hit a failed assertion when the config used to build fine?

I see that postgres uses different packages for different versions so new versions of postgres don't break updates, I'm not saying it's worth the effort, but in an ideal world should the same hold for gitlab?
