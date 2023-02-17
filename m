From: "tyler274" <tyler274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Fri, 17 Feb 2023 06:01:18 +0000
Message-ID: <216614.c1434142671@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1434142671
X-GitHub-Login: tyler274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly is a local target in Syncoid jargon?

Its anything that is not the source (the original dataset?) of a backup, but on the local machine, which would include the snapshots it makes to do the incremental send, I guess?

Anyway my best guess is still playing around with that config.
