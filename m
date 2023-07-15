From: "martin-braun" <martin-braun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub doesn't work if there is a branch and tag with the same name
Date: Sat, 15 Jul 2023 19:33:07 +0000
Message-ID: <162454.c1636870270@nixpkgs.nixlore.dev>
In-Reply-To: <162454@nixpkgs.nixlore.dev>
References: <162454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162454#issuecomment-1636870270
X-GitHub-Login: martin-braun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't that illegal? `git clone --branch` will also work for tags, so my logical conclusion was that having a tag and branch with the same name should be illegal.
