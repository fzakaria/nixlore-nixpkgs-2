From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 24 Jul 2020 07:28:13 +0000
Message-ID: <92106.c663385451@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-663385451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having that said it would be good if you also made a quick pr upstream: https://github.com/transmission/transmission/blob/master/daemon/transmission-daemon.service#L8
And have the maintainers have a look on it. We don't need to wait for them to merge it but if they do we can in future just pull their unit file in the hope it will be updated by them. We did something similar with netdata: https://github.com/netdata/netdata/pull/9234 and rspamd: https://github.com/rspamd/rspamd/pull/3442
