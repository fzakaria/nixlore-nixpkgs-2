From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Sun, 02 Oct 2022 14:38:05 +0000
Message-ID: <193920.c1264659023@nixpkgs.nixlore.dev>
In-Reply-To: <193920@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#issuecomment-1264659023
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove `  phases = [ "installPhase" ];`, it looks like it is still there.

The commit message should be changed to `hmcl-bin` instead of `hmcl`.
