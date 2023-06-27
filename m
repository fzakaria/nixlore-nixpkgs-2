From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-devices-udev-rules: init at 0.21
Date: Tue, 27 Jun 2023 21:42:17 +0000
Message-ID: <239974.r1501894192@nixpkgs.nixlore.dev>
In-Reply-To: <239974@nixpkgs.nixlore.dev>
References: <239974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239974#pullrequestreview-1501894192
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM; You might want to add a note in the description that people have to install it with `    services.udev.packages = [ pkgs.game-devices-udev-rules ];`or add a longDescription attribute describing this.

Reviewed-by: Janik-Haag <Janik-Haag@users.noreply.github.com>
