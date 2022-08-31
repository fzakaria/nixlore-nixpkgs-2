From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Wed, 31 Aug 2022 02:29:24 +0000
Message-ID: <101616.c1232377834@nixpkgs.nixlore.dev>
In-Reply-To: <101616@nixpkgs.nixlore.dev>
References: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616#issuecomment-1232377834
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering about this too, but not for Pantheon. I don't use a desktop manager at all, and in my case both gnome keyring and gpg agent works fine. But gnome keyring appears to be loading my ssh keys too.

When gnome keyring is enabled, it appears to override the `SSH_ASKPASS` from `/nix/store/dy17b2dkadsawv2sdbk5mak26lrv8y32-x11-ssh-askpass-1.2.4.1/libexec/x11-ssh-askpass` to using gnome keyring instead.

The PR doesn't seem to have been accepted. So I'm guessing right now gnome keyring and gpg agent are both loading the ssh keys?
