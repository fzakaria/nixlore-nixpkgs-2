From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalctl spam with 1/sec 'cupsd[1394]: Expiring subscriptions'
Date: Tue, 10 Jan 2023 17:35:13 +0000
Message-ID: <195090.c1377616241@nixpkgs.nixlore.dev>
In-Reply-To: <195090@nixpkgs.nixlore.dev>
References: <195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195090#issuecomment-1377616241
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to rebuild my cupsd with debugging symbols. But sadly, the spam is gone! Does somebody know how to trigger the spam? Restarting avahi-daemon.service nor dbus.service does the trick.
