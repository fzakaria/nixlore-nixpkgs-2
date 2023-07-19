From: "mdecimus" <mdecimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Wed, 19 Jul 2023 14:10:45 +0000
Message-ID: <234672.c1642163579@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1642163579
X-GitHub-Login: mdecimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for working on this!

For the sake of simplicity I propose to release just one package `stalwart-mail` containing the all-in-one version rather than multiple packages for each component. Although the all-in-one binary is slightly larger, it can also be used as a standalone JMAP, IMAP or SMTP server.

Also, there `stalwart-mail` binary can be compiled to use either a SQLite or FoundationDB backend. However, since the FoundationDB version compiled in the binary needs to match the version of the FDB cluster, I think it is better to only distribute the SQLite version.
