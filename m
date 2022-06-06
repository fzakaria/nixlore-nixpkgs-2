From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages: update to Quicklisp 2022-02-20
Date: Mon, 06 Jun 2022 09:28:47 +0000
Message-ID: <176413.c1147249111@nixpkgs.nixlore.dev>
In-Reply-To: <176413@nixpkgs.nixlore.dev>
References: <176413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176413#issuecomment-1147249111
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually just nix-build `lispPackages`, this includes everything. I asked about `cl-interpol` because I am trying to interpret ofBorg eval failure… we probably got a dep loop somewhere with the new release, but I guessed wrong where…
