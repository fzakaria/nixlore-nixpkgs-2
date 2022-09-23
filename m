From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users.user."user".openssh.authorizedKeys.keys doesnt have expected behaviour
Date: Fri, 23 Sep 2022 17:00:30 +0000
Message-ID: <192598.c1256448082@nixpkgs.nixlore.dev>
In-Reply-To: <192598@nixpkgs.nixlore.dev>
References: <192598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192598#issuecomment-1256448082
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never had any issues with this option. Maybe you're using some kind of custom sshd configuration? Check if your `/etc/ssh/sshd_config` has `AuthorizedKeysFile %h/.ssh/authorized_keys %h/.ssh/authorized_keys2 /etc/ssh/authorized_keys.d/%u`.
