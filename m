From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename zseri -> fogti, update details
Date: Wed, 06 Sep 2023 19:58:48 +0000
Message-ID: <243046.c1709015687@nixpkgs.nixlore.dev>
In-Reply-To: <243046@nixpkgs.nixlore.dev>
References: <243046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243046#issuecomment-1709015687
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
Could you please fix the CI failure? :)
If possible, try rebasing this on the current master, reorder your entry and then make sure `nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix` works locally.

Let me know if you need any help!

(This is probably the reason why no one else merged this yet)

https://github.com/NixOS/nixpkgs/actions/runs/5530584965/job/14976240054?pr=243046
