From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baserow is broken
Date: Sat, 27 Aug 2022 13:43:21 +0000
Message-ID: <188212.c1229195042@nixpkgs.nixlore.dev>
In-Reply-To: <188212@nixpkgs.nixlore.dev>
References: <188212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188212#issuecomment-1229195042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that the modules from `uvicorn[standard]` are missing. Solution could be as simple as adding something like `] ++ python3.pkgs.uvicorn.optional-dependencies.standard;`.
