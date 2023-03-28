From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Tue, 28 Mar 2023 10:00:42 +0000
Message-ID: <221862.c1486564841@nixpkgs.nixlore.dev>
In-Reply-To: <221862@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#issuecomment-1486564841
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'll need to rebase and squash your commits into

> maintainers: add colamaroro

> pulsar: init at 1.103.0

also since pulsar updates quite frequently you could look into creating an update-script https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/haste-server/update.sh
