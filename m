From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Fri, 19 Nov 2021 11:07:21 +0000
Message-ID: <145634.c973978780@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-973978780
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela override doesn't solve the problem if you work with different projects & everyone requires a different node version this will still break.
