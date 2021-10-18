From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-docs: don't sort the options XML file
Date: Mon, 18 Oct 2021 01:32:30 +0000
Message-ID: <142040.c945273406@nixpkgs.nixlore.dev>
In-Reply-To: <142040@nixpkgs.nixlore.dev>
References: <142040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142040#issuecomment-945273406
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried to figure out what the most expensive part of the module system is, ran a system instantiation with NIX_COUNT_CALLS=1, discovered that `hasPrefix` was the most often called function in the entire thing and went digging :D
