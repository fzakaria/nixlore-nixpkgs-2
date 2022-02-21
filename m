From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements to default node taints
Date: Mon, 21 Feb 2022 08:26:31 +0000
Message-ID: <154721.c1046593823@nixpkgs.nixlore.dev>
In-Reply-To: <154721@nixpkgs.nixlore.dev>
References: <154721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154721#issuecomment-1046593823
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latter is technically a breaking change for clusters that don't use `services.kubernetes.roles`. What do you think @saschagrunert ? Will it require a rel-note?

Yeah I agree, let's add a release note for that one.
