From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: Allow to use Python plugins
Date: Mon, 26 Oct 2020 19:48:33 +0000
Message-ID: <101571.c716783181@nixpkgs.nixlore.dev>
In-Reply-To: <101571@nixpkgs.nixlore.dev>
References: <101571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101571#issuecomment-716783181
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pamplemousse for additional python libraries you have 3 options: use an override to extend `propagatedBuildInputs` or extend the PYTHONPATH with nix-shell or an wrapper around the executable set extends PYTHONPATH.
