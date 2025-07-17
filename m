From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add jmespath by default
Date: Thu, 17 Jul 2025 13:30:57 +0000
Message-ID: <173364.c3084085234@nixpkgs.nixlore.dev>
In-Reply-To: <173364@nixpkgs.nixlore.dev>
References: <173364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173364#issuecomment-3084085234
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. And changed `extraPackages` from a list to a function. With my experience with nix, this is a way to go when there are multiple interpreter versions. A function takes a list of python packages. For example `ansible.override {extraPackages = ps: [ps.prettytable];}` will allow to use community.general.to_prettytable filter.
