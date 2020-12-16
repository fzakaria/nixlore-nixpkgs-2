From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Wed, 16 Dec 2020 13:01:38 +0000
Message-ID: <106858.c746253981@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-746253981
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I swear we had an issue tracking removing `libfido2` from `opensshMinimal` so that not everything pulls in `systemd` but I can not find it. Anyhow; we should still do that =)
