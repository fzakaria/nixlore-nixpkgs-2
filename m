From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Mon, 17 Aug 2020 12:46:27 +0000
Message-ID: <95225.r468429627@nixpkgs.nixlore.dev>
In-Reply-To: <95225@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#pullrequestreview-468429627
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aha! Got it to work. A nix-shell isn't enough, mangohud needs to be in your user env.

The missing library messages still show up weirdly but that's a cosmetic issue we can fix later.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
