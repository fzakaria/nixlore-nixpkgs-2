From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: 0.10.1 -> 0.10.2
Date: Sun, 14 Mar 2021 03:49:20 +0000
Message-ID: <115611.r611656800@nixpkgs.nixlore.dev>
In-Reply-To: <115611@nixpkgs.nixlore.dev>
References: <115611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115611#pullrequestreview-611656800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look mostly okay. Sound icons support was added to generic backends which hardcodes a FHS path https://github.com/brailcom/speechd/commit/06c931318a1ae619032bb5700aa9d56975ca9790 but we have not packaged [sound icons](https://freebsoft.org/pub/projects/sound-icons/) yet anyway.
