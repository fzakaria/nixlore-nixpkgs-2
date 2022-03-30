From: "SDAChess" <SDAChess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11-495.44-5.17 failed to build in latest update
Date: Wed, 30 Mar 2022 21:42:36 +0000
Message-ID: <166410.c1083653404@nixpkgs.nixlore.dev>
In-Reply-To: <166410@nixpkgs.nixlore.dev>
References: <166410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166410#issuecomment-1083653404
X-GitHub-Login: SDAChess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try removing any  ``boot.kernelPackages`` override in your system configuration. That solves it
