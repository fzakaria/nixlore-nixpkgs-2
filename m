From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Mon, 14 Nov 2022 10:50:28 +0000
Message-ID: <199150.c1313469061@nixpkgs.nixlore.dev>
In-Reply-To: <199150@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#issuecomment-1313469061
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, the paths that originally could only be YAML files can now point to directories as well.
I decided to not alter the option-tree even more because people have already started their migrations apparently and we should come to an end here.

@NixOS/release-engineers @NixOS/nixos-release-managers this should end up in 22.11 as it fixes a few remaining issues of the previous Grafana refactoring. Additional reviews would be fairly useful before merging that.
