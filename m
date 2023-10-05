From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraFlags in nixos containers can't handle values with spaces
Date: Thu, 05 Oct 2023 14:09:06 +0000
Message-ID: <198857.c1748979754@nixpkgs.nixlore.dev>
In-Reply-To: <198857@nixpkgs.nixlore.dev>
References: <198857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198857#issuecomment-1748979754
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone try `lib.escapeShellArgs` instead of `lib.concatStringsSep`?
