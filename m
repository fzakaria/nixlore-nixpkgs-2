From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapt semantics of autopatchelfHook for single files
Date: Mon, 28 Mar 2022 19:40:27 +0000
Message-ID: <166118.c1081063308@nixpkgs.nixlore.dev>
In-Reply-To: <166118@nixpkgs.nixlore.dev>
References: <166118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166118#issuecomment-1081063308
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... which IMHO is not a big issue since due to their pre-compiled nature no time is wasted with compiling :-)

Sadly, sometimes they are not marked as preferLocalBuild and the NoHyDrA option :-).
[EDIT] :thinking: Albeit, you still want to compile them, it is just that they do not take too much resources from hydra. My bad. That being said, running nix-review locally was a huge hassle, taking hours and hours. So maybe we have more things depending on binaries than we think or ought to have. [/EDIT]
