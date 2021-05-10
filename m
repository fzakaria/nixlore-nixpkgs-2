From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 10 May 2021 04:09:47 +0000
Message-ID: <121555.c836141959@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-836141959
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one more thing I noticed.
using mix2nix all the dependencies are used (even the dev ones). There should be a way to specify only prod dependencies ? That's not a major concern, maybe we can leave that for improvements.
I know the node2nix things has a flag just for that.
