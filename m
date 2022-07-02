From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourou: init at 0.7.2
Date: Sat, 02 Jul 2022 07:00:01 +0000
Message-ID: <179678.c1172849119@nixpkgs.nixlore.dev>
In-Reply-To: <179678@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678#issuecomment-1172849119
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on Darwin. Add `meta.broken = stdenv.isDarwin;`
