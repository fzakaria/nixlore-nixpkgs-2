From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuptime: 5.0.2 -> 5.1.0
Date: Sat, 22 Jan 2022 06:38:36 +0000
Message-ID: <156134.c1019076403@nixpkgs.nixlore.dev>
In-Reply-To: <156134@nixpkgs.nixlore.dev>
References: <156134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156134#issuecomment-1019076403
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note it attempts to update the database on first run of the new version
this fails when not ran as the `_tuptime` user
but succeeds when it runs as that user when set up by NixOS
