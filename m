From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password hashes from mkpasswd result in unusable passwords
Date: Mon, 12 Sep 2022 15:03:02 +0000
Message-ID: <136104.c1243875913@nixpkgs.nixlore.dev>
In-Reply-To: <136104@nixpkgs.nixlore.dev>
References: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104#issuecomment-1243875913
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue still relevant ? I've tried generating a password using `mkpasswd` with a random salt from `/dev/urandom` but saw very weird non-printable characters, I inputted a random salt but with only printable characters, and took the result (I was in the installation minimal ISO NixOS 22.10) and set it up for the `nixos` user, using `pkgs.lib.mkForce <value>` and then a `nixos-rebuild switch` and it worked alright to log in and lock the installation medium using `vlock`.
