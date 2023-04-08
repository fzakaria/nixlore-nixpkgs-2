From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Sat, 08 Apr 2023 20:05:36 +0000
Message-ID: <224258.c1500968188@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1500968188
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, notify_push is written in rust and doesn't actually execute php to parse the config, which is why this doesn't work.
