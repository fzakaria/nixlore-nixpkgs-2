From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Wed, 19 Jan 2022 15:24:58 +0000
Message-ID: <135841.c1016577488@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-1016577488
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MichaelAkvo if you are using the `unstable` branch of nixpkgs you can use the PR author's branch as your base for nixpkgs.
You can clone his fork and switch to the tuxedo branch then run this:
`nixos-rebuild -I nixpkgs=/path/to/your/version/of/nixpkgs` switch

As for myself I have some migration work to do on my tuxedo computer then I'll start using this and come with feedback
