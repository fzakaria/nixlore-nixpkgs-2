From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 14 Apr 2023 07:41:04 +0000
Message-ID: <225513.c1508069720@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1508069720
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding this: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-1501629665
Building the package RDatasets works but as soon as I try to import it, it fails because it is trying to open a read-only file from `julia-depot/depot/logs/scratch_usage.toml`. Is there any easy way to solve this? Or will this require a change in upstream itself?
