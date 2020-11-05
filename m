From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python-unstable "run"
Date: Thu, 05 Nov 2020 07:20:54 +0000
Message-ID: <102858.c722193398@nixpkgs.nixlore.dev>
In-Reply-To: <102858@nixpkgs.nixlore.dev>
References: <102858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102858#issuecomment-722193398
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some configuration issues, in which jobs were not correctly assigning jobs. Also, I think there were some regressions in the latest release of nix. 

You can see the large number of aborted jobs with arch https://hydra.nixos.org/eval/1624335
