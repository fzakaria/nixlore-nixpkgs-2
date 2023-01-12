From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poetry: don't use poetry2nix
Date: Thu, 12 Jan 2023 03:23:00 +0000
Message-ID: <209534.c1379762911@nixpkgs.nixlore.dev>
In-Reply-To: <209534@nixpkgs.nixlore.dev>
References: <209534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209534#issuecomment-1379762911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested poetry after removing `$out/nix-support/propagated-build-inputs` and it seems like symlinking poetry-core, as was done previously, isn't necessary. Can you check?
