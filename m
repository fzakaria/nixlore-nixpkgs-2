From: "laduke" <laduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Wed, 22 Jan 2025 04:49:37 +0000
Message-ID: <229235.c2606289772@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-2606289772
X-GitHub-Login: laduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh the logs are in the journal, but they aren't associated with the unit. you gotta `journalctl -e` then grep around for your logs.
