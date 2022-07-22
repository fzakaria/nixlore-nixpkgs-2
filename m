From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make sure all the device nodes are created in stage1
Date: Fri, 22 Jul 2022 06:50:04 +0000
Message-ID: <179693.c1192244006@nixpkgs.nixlore.dev>
In-Reply-To: <179693@nixpkgs.nixlore.dev>
References: <179693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179693#issuecomment-1192244006
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to have a systemd fork but we moved away from and moved to patch sets to make our life as maintainers slightly easier as we have been on a multi-year effort to drop or upstream as many patches as possible. We want to run systemd as vanilla as possible as it lowers maintenance burden for us.

And the fact that we can remove this patch again signals this is the better choice from a maintenance perspective :)
