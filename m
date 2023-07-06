From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Thu, 06 Jul 2023 03:06:23 +0000
Message-ID: <241277.c1622892849@nixpkgs.nixlore.dev>
In-Reply-To: <241277@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#issuecomment-1622892849
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added gtk3 to postInstall since ironbar [depends on](https://github.com/JakeStanger/ironbar/blob/fc820746a4eb583bcea59d1fc41adad7e43628b5/src/modules/launcher/mod.rs#L253) `gtk-launch`.

@yavko If you fork nixpkgs and make a commit adding yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix I should be able to add that commit to this PR. Format should be `maintainers: add name`.
