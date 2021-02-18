From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s doesn't work with unified cgroups and the docker runtime
Date: Thu, 18 Feb 2021 08:49:57 +0000
Message-ID: <111835.c781184882@nixpkgs.nixlore.dev>
In-Reply-To: <111835@nixpkgs.nixlore.dev>
References: <111835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111835#issuecomment-781184882
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried the workaround mentioned above: Setting
`systemd.enableUnifiedCgroupHierarchy = false;` also fixes the problem for the kubernetes service
