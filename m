From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Mon, 16 Oct 2023 23:13:20 +0000
Message-ID: <260255.c1765409515@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1765409515
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the unversioned attribute name always point to the latest version is somewhat a nixpkgs convention.

I think it's a good idea to always have the user explicitly set the package (version) they want to run though, so I'd prefer dropping the default in the module system, and documenting it in the release notes.

Users then always consciously choose the version they run, which seems less brittle than state version comparisons, which might not capture the full picture either.
