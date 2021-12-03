From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k9s: 0.24.15 -> 0.25.7
Date: Fri, 03 Dec 2021 13:47:18 +0000
Message-ID: <148433.c985534216@nixpkgs.nixlore.dev>
In-Reply-To: <148433@nixpkgs.nixlore.dev>
References: <148433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148433#issuecomment-985534216
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error log: http://ix.io/3GSk

I think adding a `preCheck = "export HOME=$(mktemp -d)";` maybe will work.
