From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add option to make certificates world readable
Date: Sat, 03 Apr 2021 23:21:05 +0000
Message-ID: <118428.c812939808@nixpkgs.nixlore.dev>
In-Reply-To: <118428@nixpkgs.nixlore.dev>
References: <118428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118428#issuecomment-812939808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you not using a reverse proxy that does TLS? If you are using nginx then you only need this line and you are done: ``users.users.nginx.extraGroups = [ "acme" ];``
