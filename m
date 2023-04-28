From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Fri, 28 Apr 2023 00:26:45 +0000
Message-ID: <228422.c1526809947@nixpkgs.nixlore.dev>
In-Reply-To: <228422@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#issuecomment-1526809947
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you know how to programmatically retrieve a runner registration token from a gitea instance. Not keen on mocking the gitea API.

https://github.com/go-gitea/gitea/pull/23762

I guess we could start by running a test that checks runner registration. A test that actually tries to build something might be more difficult as that requires networking and other weird stuff...
