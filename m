From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Fri, 04 Sep 2020 18:36:33 +0000
Message-ID: <96624.c687315002@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#issuecomment-687315002
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently working on your change requests, removed tox on oslo-config test suite but I now have another circular dependency graph ( a bit simpler this time) : 
oslo-config test suite requires oslo-log
oslo-log requires oslo-config.
So I'm just checking import oslo_config for now.
