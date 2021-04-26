From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: make toDerivation x always work when isStorePath x
Date: Mon, 26 Apr 2021 15:50:26 +0000
Message-ID: <119406.c826947342@nixpkgs.nixlore.dev>
In-Reply-To: <119406@nixpkgs.nixlore.dev>
References: <119406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119406#issuecomment-826947342
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better fix would be to error out when a list is passed. This way you might slip in a list of numbers and get really confusing error message.
