From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pidgin doesn't connect to jabber servers with letsencrypt certificates
Date: Wed, 27 Oct 2021 09:54:58 +0000
Message-ID: <141537.c952746053@nixpkgs.nixlore.dev>
In-Reply-To: <141537@nixpkgs.nixlore.dev>
References: <141537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141537#issuecomment-952746053
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it happens because pidgin has its own certs in `share/purple/ca-certs`. So it could be fixed in a similar way with https://github.com/NixOS/nixpkgs/pull/140757 (but not sure which of files should be replaced)
