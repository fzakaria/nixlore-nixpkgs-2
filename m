From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: move libxml2 to propagatedBuildInputs
Date: Thu, 01 Jul 2021 21:06:07 +0000
Message-ID: <128586.c872549893@nixpkgs.nixlore.dev>
In-Reply-To: <128586@nixpkgs.nixlore.dev>
References: <128586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128586#issuecomment-872549893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if these are only needed when linking statically, can we only propagate them when `stdenv.isStatic`?
