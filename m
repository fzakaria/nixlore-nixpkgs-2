From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Sun, 20 Nov 2022 19:08:51 +0000
Message-ID: <199150.c1321216659@nixpkgs.nixlore.dev>
In-Reply-To: <199150@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#issuecomment-1321216659
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it just occurred to me that it should most likely be possible to allow both YAML and Nix configurations simultaneously (when keeping the current option-structure inside `provisioning.alerting`). However, this should be implemented in a follow-up. This change ensures a smooth migration to the new module and thus should be part of the new release branch tomorrow, so I'll merge as soon as CI is finished.
