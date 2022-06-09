From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syntax error, unexpected '=', expecting ')' in system.replaceRuntimeDependencies
Date: Thu, 09 Jun 2022 23:58:12 +0000
Message-ID: <177103.c1151727155@nixpkgs.nixlore.dev>
In-Reply-To: <177103@nixpkgs.nixlore.dev>
References: <177103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177103#issuecomment-1151727155
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`=` is not allowed in path literals. try quoting the paths
