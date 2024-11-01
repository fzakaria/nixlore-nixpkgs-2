From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg-agent user services do not work anymore, making it unusable as a ssh-agent
Date: Fri, 01 Nov 2024 16:37:45 +0000
Message-ID: <213794.c2452192723@nixpkgs.nixlore.dev>
In-Reply-To: <213794@nixpkgs.nixlore.dev>
References: <213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213794#issuecomment-2452192723
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's relevant anymore: we now have our own systemd units in nixpkgs, use the system-wide configuration to set up pinentry program (so even if gnupg autostarts the agent it will work) and I've never seen that error about `--supervised`.  Anyway, here is the [gnupg test](https://hydra.nixos.org/build/276489221): it passed, so gnupg-agent, including SSH support, is working fine.
