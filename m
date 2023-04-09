From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix assertions leaking into YAML
Date: Sun, 09 Apr 2023 14:22:51 +0000
Message-ID: <224891.c1501140729@nixpkgs.nixlore.dev>
In-Reply-To: <224891@nixpkgs.nixlore.dev>
References: <224891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224891#issuecomment-1501140729
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Want to add that the leakage of assertion into the yaml file doesn't cause any problem with the behavior of `grafana` itself.
