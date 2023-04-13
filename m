From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifcfg: init at 0.23
Date: Thu, 13 Apr 2023 14:01:09 +0000
Message-ID: <225976.c1507025147@nixpkgs.nixlore.dev>
In-Reply-To: <225976@nixpkgs.nixlore.dev>
References: <225976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225976#issuecomment-1507025147
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for submitting this new Python module, looks interesting :) Since it is a module we have to rename the commit and PR title to `python3Packages.ifcg: init at 0.23`.

Not sure about this but usully we add `pytestCheckHook` to `checkInputs` to enforce running tests the nixpkgs way.
