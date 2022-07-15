From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/jenkins: Introduce declarative credentials management
Date: Fri, 15 Jul 2022 09:05:50 +0000
Message-ID: <121958.c1185339579@nixpkgs.nixlore.dev>
In-Reply-To: <121958@nixpkgs.nixlore.dev>
References: <121958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121958#issuecomment-1185339579
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a plugin to manage credentials: https://plugins.jenkins.io/credentials/. Useful to get stuff from SCMs, sign releases, and so on.

So this change depends on users having that plugin already installed? And currently that means imperatively installing the credentials plugin? Maybe we should get declarative plugin support in jenkins first?
