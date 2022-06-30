From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Thu, 30 Jun 2022 15:31:33 +0000
Message-ID: <179715.c1171365693@nixpkgs.nixlore.dev>
In-Reply-To: <179715@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#issuecomment-1171365693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that trackma-qt doesn't show anime cover image, and trackma-qt4 is broken.

Yeah... I'm really having trouble packaging QT stuff (had a similar problem with https://github.com/NixOS/nixpkgs/pull/176331#discussion_r890616151). Should we not expose `trackma-qt` on `all-packages.nix` for now?
