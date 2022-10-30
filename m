From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.restic: Add option for starting restic backup after systemd unit completes
Date: Sun, 30 Oct 2022 08:38:46 +0000
Message-ID: <153689.c1296168973@nixpkgs.nixlore.dev>
In-Reply-To: <153689@nixpkgs.nixlore.dev>
References: <153689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153689#issuecomment-1296168973
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jacobgreenleaf I believe it could, but I think perhaps serviceConfig should include `network-online.target` in the after by default, or only if Persistent is true. That's probably a discussion for over there.
