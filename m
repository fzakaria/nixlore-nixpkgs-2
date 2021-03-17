From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-task do not creates expected `task` executable
Date: Wed, 17 Mar 2021 19:34:10 +0000
Message-ID: <116555.c801354399@nixpkgs.nixlore.dev>
In-Reply-To: <116555@nixpkgs.nixlore.dev>
References: <116555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116555#issuecomment-801354399
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @danieldk 
cc #93619

It should be fine to not not rename: nix-env should be able to handle it using `nix-env --set-flag priority 10 task-warrior`, `buildInputs` should preserve the order in the $PATH, and there is always an option to refer to an executable by its full name as `${go-task}/bin/task`.
