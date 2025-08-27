From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Wed, 27 Aug 2025 22:15:34 +0000
Message-ID: <228972.c3229904387@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-3229904387
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made a bit of progress. in my most recent commit it seems we're at the point where the binary docker-desktop is trying to launch a the systemd unit "docker-desktop.service". I'm unsure how packages normally handle this type of thing, since obviously service configuration is normally done in nixos configuration. any ideas on where to go from here? 

looking at comments above, this is about where others got to as well. worst-case is that i bite the bullet and turn it into a full nixos module, but that seems like overkill - there has to be some way to wrap it to not use the service.
