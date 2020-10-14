From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: test & build shared library
Date: Wed, 14 Oct 2020 14:42:49 +0000
Message-ID: <97470.c708450028@nixpkgs.nixlore.dev>
In-Reply-To: <97470@nixpkgs.nixlore.dev>
References: <97470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97470#issuecomment-708450028
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlorianFranzen fixed the waybar build. It came down to version mismatch on fmt library: spdlog uses v7..., waybar used fmt in nixpkgs which expected v6...

Changing title to reflect fmt update too.
