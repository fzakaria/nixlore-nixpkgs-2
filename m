From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs manual build failure
Date: Thu, 02 Feb 2023 20:34:09 +0000
Message-ID: <214209.c1414339455@nixpkgs.nixlore.dev>
In-Reply-To: <214209@nixpkgs.nixlore.dev>
References: <214209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214209#issuecomment-1414339455
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is caused by multiple h1s in a module chapter. the h1 is used as the title for a chapter in the manual (and label of the toc link), if you have multiple of thise it'll get confused.
