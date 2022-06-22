From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: running out of file descriptors on NixOS
Date: Wed, 22 Jun 2022 02:44:40 +0000
Message-ID: <177511.c1162568892@nixpkgs.nixlore.dev>
In-Reply-To: <177511@nixpkgs.nixlore.dev>
References: <177511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177511#issuecomment-1162568892
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the "fix" of just allowing the tailscaled process infinite fds, I found this happening again, so I'm not as sure that that actually is the issue. Disabling tailscale "magic dns" has prevented the problem, so it is an issue with that.
