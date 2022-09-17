From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: init at 1.0.0-beta.7
Date: Sat, 17 Sep 2022 10:12:13 +0000
Message-ID: <191443.c1250043269@nixpkgs.nixlore.dev>
In-Reply-To: <191443@nixpkgs.nixlore.dev>
References: <191443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191443#issuecomment-1250043269
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not build on `x86_64-darwin`, since it seems `rocksdb` requires apple sdk >= 10.14, but we have only 10.12 in nixpkgs.
