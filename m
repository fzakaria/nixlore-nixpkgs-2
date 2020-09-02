From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 02 Sep 2020 16:14:56 +0000
Message-ID: <91213.c685841841@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-685841841
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks NixOps, which assumes that `rsync` is available on the target host. Worse yet, it deploys one last time just fine and everything looks peachy keen, but then the *next* time you deploy, it breaks when it attempts to upload keys.
