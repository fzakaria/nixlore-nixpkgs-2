From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: add supplementary groups option
Date: Tue, 16 Mar 2021 11:56:21 +0000
Message-ID: <116327.c800196002@nixpkgs.nixlore.dev>
In-Reply-To: <116327@nixpkgs.nixlore.dev>
References: <116327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116327#issuecomment-800196002
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is nice for convenience, you should just be able to specify that as `systemd.services.promtail.serviceConfig.SupplementaryGroups = [ "nginx" ];` in your system config and it should be merged, as those are lists of the same priority.
