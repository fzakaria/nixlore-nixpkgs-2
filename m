From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 3.6.5 -> 4.0.1
Date: Mon, 31 Oct 2022 18:45:46 +0000
Message-ID: <198120.c1297519093@nixpkgs.nixlore.dev>
In-Reply-To: <198120@nixpkgs.nixlore.dev>
References: <198120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198120#issuecomment-1297519093
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we should add an override to `pyshark` to use the supported `wireshark` version and add a comment and a link to your PR? This way we could update the `wireshark` nixpkgs-wide and `pyshark` would continue to work and can use the new version when upstream supports it.

I'm not quite sure what you are proposing exactly.
Wouldn't we need to keep a second wireshark package around to use as an override for that?
Or can we override the wireshark `src`?
