From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Thu, 03 Dec 2020 14:48:59 +0000
Message-ID: <105439.c738042075@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-738042075
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I bisected the failure, it's [473b341](https://github.com/NixOS/nixpkgs/commit/473b341fb1aa01c23eb0ed942a03463cf029e21b), not the big sur change.

Wow, really? That looks so innocent... :smile: 

Does libmodplug build when manually adding the `-macosx_version_min 10.12` linker arguments?
