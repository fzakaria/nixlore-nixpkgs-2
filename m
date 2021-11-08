From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Mon, 08 Nov 2021 11:19:33 +0000
Message-ID: <145004.c963052528@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#issuecomment-963052528
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the idea behind this PR!

One thing that always struck me when using the yarn2nix tool is the very weird layout of the result. It generates a `deps` directory and puts everything in separate directories. Going back closer to the yarn standard is really positive in my opinion.

ofborg still seems to fail, but it's probably some details. I don't have any comment about the general approach, it sounds good to me.

Happy to test when the PR is ready.
