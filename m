From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable test timeouts in meson check globally
Date: Tue, 24 Mar 2026 22:59:28 +0000
Message-ID: <247024.c4121961785@nixpkgs.nixlore.dev>
In-Reply-To: <247024@nixpkgs.nixlore.dev>
References: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-4121961785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by  #356589 

If a package calls `meson test` manually, `--timeout-multiplier 0` will need to be added manually as well.
