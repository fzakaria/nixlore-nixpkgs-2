From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add package option
Date: Mon, 24 Jul 2023 17:43:16 +0000
Message-ID: <219700.c1648338133@nixpkgs.nixlore.dev>
In-Reply-To: <219700@nixpkgs.nixlore.dev>
References: <219700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219700#issuecomment-1648338133
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record, there's been some discussion in the nixpkgs dev matrix room. There's a bit back and forth on what's to be the solution, but I think we should aim to add it to the contributing guidelines.

> Note: You shouldn’t necessarily make package options for all of your modules. You can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays).

This piece of documentation is too unclear IMO. It does not define how to determine whether or whether not to add a package option. It just states that you can choose not to use it. We should either create a much more rigid guideline, or come up with another solution.
