From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Fri, 21 May 2021 21:20:09 +0000
Message-ID: <123896.c846266826@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#issuecomment-846266826
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pantalaimon has two possible use cases at least: for bots, and for users of non e2e ready software like fractal. For the second use case, pantalaimon is meant to be run as a systemd user service inside the session of the user so that it can display notifications. I am afraid that if a user sees that there is a module for pantalaimon, they try to use it, but it will fail to work because this module uses a system service run as a dynamic user. So I'm not very happy with this module.


Anyway I'm a bit puzzled by this recommendation of e2e room for the bot, as the system administrator has about the same priviledged as mjolnir, right?
