From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-containers: use SIGTERM to stop containers
Date: Fri, 30 Apr 2021 09:15:27 +0000
Message-ID: <121021.c829960452@nixpkgs.nixlore.dev>
In-Reply-To: <121021@nixpkgs.nixlore.dev>
References: <121021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121021#issuecomment-829960452
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This LGTM in general, but can we add a simply invocation of stopping a container to one of our VM tests, to keep testing this, and ensure it doesn't regress anymore?
