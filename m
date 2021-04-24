From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 101: salt-3001.7: 1 advisory [7.8]
Date: Sat, 24 Apr 2021 20:42:50 +0000
Message-ID: <120414.c826150686@nixpkgs.nixlore.dev>
In-Reply-To: <120414@nixpkgs.nixlore.dev>
References: <120414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120414#issuecomment-826150686
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [Bugzilla Ticket](https://bugzilla.suse.com/show_bug.cgi?id=1182382) this only affects OpenSuse. Not sure why the NVD has a second configuration for `cpe:2.3:a:saltstack:salt:*:*:*:*:*:*:*:*` up to (excluding) version 3002.2-3 when it appears to correctly be `SUSE Linux Enterprise Server 15 SP 3` correctly. Maybe I should ask NIST to correct this.
