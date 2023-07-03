From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Mon, 03 Jul 2023 19:12:33 +0000
Message-ID: <241313.c1619028381@nixpkgs.nixlore.dev>
In-Reply-To: <241313@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#issuecomment-1619028381
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`molecule-plugins` depends on `molecule` in upstream repo. I'm not sure if plugins can be tested separately.

Maybe I'm not knowledgeable enough but it seemed easier to implement reversing the dependencies in nixpkgs. Actually I don't know how it would work (if it would work at all) when someone wanted to get molecule with plugins installed. I know one can install python with some packages (like requests) but I have no idea if it is possible to do something like: `nix profile install nixpkgs#molecule nixpkgs#python3.pkgs.molecule-plugins`. Would that get one molecule with plugins? Maybe my understanding is limited.
