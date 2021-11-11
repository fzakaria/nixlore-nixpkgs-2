From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Thu, 11 Nov 2021 10:30:31 +0000
Message-ID: <141018.r803640773@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#pullrequestreview-803640773
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If logging type is systemd, php-systemd needs to be present on the system. Is this the case? Or do we have to take care of that too?

Hmm, have you checked if `syslog` is sufficient? IIRC that's sufficient to write to a journal, but I may be wrong.
