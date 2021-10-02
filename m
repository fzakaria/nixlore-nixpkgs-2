From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 1.1.39 -> 1.1.42
Date: Sat, 02 Oct 2021 20:09:04 +0000
Message-ID: <140273.c932814044@nixpkgs.nixlore.dev>
In-Reply-To: <140273@nixpkgs.nixlore.dev>
References: <140273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140273#issuecomment-932814044
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a permissions problem when trying to run the demo.
```
Error while running reload_script: filesystem error: copy_file "/nix/store/mc7acyvr73npi26jqawmpv4pj334mz84-factorio-demo-1.1.41/share/factorio/data/base/campaigns/tutorial/lualib/new-hope-util.lua" to "/home/tom/.factorio/temp/currently-playing/new-hope-util.lua" failed: Permission denied [/nix/store/mc7acyvr73npi26jqawmpv4pj334mz84-factorio-demo-1.1.41/share/factorio/data/base/campaigns/tutorial/lualib/new-hope-util.lua] [/home/tom/.factorio/temp/currently-playing/new-hope-util.lua]
```
Looked at a few things like making a "currently-playing" directory, checking permissions, with no luck This is likely something I'm doing wrong.
