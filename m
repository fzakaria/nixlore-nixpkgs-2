From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Mon, 02 Jan 2023 15:32:53 +0000
Message-ID: <208747.c1369039490@nixpkgs.nixlore.dev>
In-Reply-To: <208747@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#issuecomment-1369039490
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil: I think that is the way forward generally but `libconfig` doesn't really have much of an ecosystem or any CLI tools as far as I can tell so I'd like to continue with this PR as-is. I'm already 3.5 layers deep (https://github.com/NixOS/nixpkgs/pull/165936 -> https://github.com/NixOS/nixpkgs/pull/167388 -> [this PR] -> taking over as upstream maintainer soon most likely) and would really rather not recurse more.
