From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 17.0.6 -> 17.0.9, 18.0.7 -> 18.0.9, 19.0.1 -> 19.0.3
Date: Tue, 06 Oct 2020 15:42:59 +0000
Message-ID: <97751.c704361457@nixpkgs.nixlore.dev>
In-Reply-To: <97751@nixpkgs.nixlore.dev>
References: <97751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97751#issuecomment-704361457
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to do this by declaring `services.nextcloud.package = pkgs.nextcloud18;` in your NixOS config.
