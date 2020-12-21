From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Mon, 21 Dec 2020 17:58:22 +0000
Message-ID: <104160.c749112202@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#issuecomment-749112202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would clone the pop-os repo, find the gjs references (see the files mentioned in https://github.com/NixOS/nixpkgs/pull/104160#issuecomment-749005632), replace them with `@gjs@/bin/gjs` and then create a patch using `git diff > fix-paths.patch`. You can then apply it as shown in https://github.com/NixOS/nixpkgs/pull/104160#issuecomment-749008197.
