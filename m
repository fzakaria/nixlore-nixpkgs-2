From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: init at 1.16.2
Date: Thu, 14 Jan 2021 14:13:42 +0000
Message-ID: <108741.c760222087@nixpkgs.nixlore.dev>
In-Reply-To: <108741@nixpkgs.nixlore.dev>
References: <108741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108741#issuecomment-760222087
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hooray. I have now managed to remove all the outstanding references into the nix store from the envoy.deps build, which should avoid the hash changing as dependency versions are bumped.
