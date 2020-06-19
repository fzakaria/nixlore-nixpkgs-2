From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Fri, 19 Jun 2020 16:36:52 +0000
Message-ID: <89493.c646734866@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-646734866
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting phases should be avoided and is really only for generic builders. Much better to pass things like `dontBuild = true;`.
