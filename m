From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.vercel: it's not using the system Go for Go cloud functions on vercel dev
Date: Wed, 03 Jul 2024 15:33:52 +0000
Message-ID: <165857.c2206579329@nixpkgs.nixlore.dev>
In-Reply-To: <165857@nixpkgs.nixlore.dev>
References: <165857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165857#issuecomment-2206579329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are doing it wrong. The go keyword denotes the language version to use, not the compiler. They should just use the go version from PATH.
