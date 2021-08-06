From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isso: javascript files not generated during packaging
Date: Fri, 06 Aug 2021 00:20:50 +0000
Message-ID: <129277.c893911030@nixpkgs.nixlore.dev>
In-Reply-To: <129277@nixpkgs.nixlore.dev>
References: <129277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129277#issuecomment-893911030
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented a quick'n'dirty fix here: https://github.com/RaitoBezarius/nixexprs/commit/46e39453806a9f5eac6f75a2c0402d1b817dc61d consisting into using `node2nix` on the upstream `package.json` to generate the proper environment so that `make js` can execute itself.

Feel free to use it or open a PR to nixpkgs with it, if it makes sense. :)
