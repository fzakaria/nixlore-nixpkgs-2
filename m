From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_2: init at 1.2.2
Date: Fri, 19 Nov 2021 12:28:47 +0000
Message-ID: <146565.c974030651@nixpkgs.nixlore.dev>
In-Reply-To: <146565@nixpkgs.nixlore.dev>
References: <146565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146565#issuecomment-974030651
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be in favor of adopting the new version 1.2.0 as default, maybe keeping `nomad_0_12` around while it's still supported (last [release 0.12.12](https://github.com/hashicorp/nomad/blob/v0.12.12/CHANGELOG.md) is from May 2021). [1.0.13](https://github.com/hashicorp/nomad/blob/v1.0.13/CHANGELOG.md) is from November 15, [1.1.7](https://github.com/hashicorp/nomad/blob/v1.1.7/CHANGELOG.md) is from November 15 as well.
If we'd want to follow HashiCorp's model, we'd then have:
`nomad_0_12`, currently `0.12.12`
`nomad_1_0`, currently `1.0.13`
`nomad_1_1`, currently `1.1.7`, and
`nomad` at version `1.2.0`
