From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Tue, 13 Apr 2021 09:17:13 +0000
Message-ID: <119306.c818585731@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-818585731
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so after all the ranting, the best solution offhand seems to be to give https://github.com/NixOS/nixpkgs/pull/116455/files#diff-56652f3dbfb669e8cb7c4ee4c16cc79ccdb8c6b89bbbf8d92751ad92c57288a9R90 a default value.

It's less complex than a restoration service for /run/whatever, which you probably want to be ephemeral anyway.

So we just need to pick a directory to set it to by default.
