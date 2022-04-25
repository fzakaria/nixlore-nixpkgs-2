From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split dns with systemd-resolved + tailscale stop working after a deploy
Date: Mon, 25 Apr 2022 21:00:57 +0000
Message-ID: <104414.c1109035835@nixpkgs.nixlore.dev>
In-Reply-To: <104414@nixpkgs.nixlore.dev>
References: <104414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104414#issuecomment-1109035835
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And just for the record: unstable has tailscale 1.24.0, 21.11 has 1.22.2. Both of those have the resolved management bugfix, so all currently supported versions of NixOS should be happy.
