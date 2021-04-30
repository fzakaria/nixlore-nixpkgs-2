From: "fkarg" <fkarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p: unsafeDiscardStringContext missing error
Date: Fri, 30 Apr 2021 10:00:09 +0000
Message-ID: <119739.c829985156@nixpkgs.nixlore.dev>
In-Reply-To: <119739@nixpkgs.nixlore.dev>
References: <119739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119739#issuecomment-829985156
X-GitHub-Login: fkarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help! The in #118481 mentioned `nix-env --rollback` and restarting `nix-daemon` somehow did the trick, and everything is working properly now.
