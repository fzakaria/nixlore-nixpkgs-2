From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Sun, 30 Oct 2022 19:02:32 +0000
Message-ID: <198691.r1161178185@nixpkgs.nixlore.dev>
In-Reply-To: <198691@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#pullrequestreview-1161178185
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we make `null` the default, so users who have just enabled the service don't have to set it to `null` manually? Or is that not ideal?
