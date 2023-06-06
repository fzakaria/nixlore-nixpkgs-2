From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Tue, 06 Jun 2023 08:27:09 +0000
Message-ID: <89384.c1578172054@nixpkgs.nixlore.dev>
In-Reply-To: <89384@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#issuecomment-1578172054
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could restore it if we want to, cryptpad is now using NodeJS 16

I remember that the main painpoint in packaging `cryptpad` was that they use `bower` to bundle their front-end dependencies. As far as I can remember, `bower` was introducing the dependency on `node` 12...

And so far, no hints on their part in getting rid of it: https://github.com/cryptpad/cryptpad/issues/295#issuecomment-1373267211 .
