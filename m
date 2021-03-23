From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Tue, 23 Mar 2021 04:12:32 +0000
Message-ID: <117168.c804602666@nixpkgs.nixlore.dev>
In-Reply-To: <117168@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#issuecomment-804602666
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It reads my configuration file even before from /etc/.

Really? `sensors` command doesn't read configuration files from /etc unless --config-file is explicitly specified.
