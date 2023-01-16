From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.mapAttrs': fix example
Date: Mon, 16 Jan 2023 08:53:15 +0000
Message-ID: <210995.c1383685102@nixpkgs.nixlore.dev>
In-Reply-To: <210995@nixpkgs.nixlore.dev>
References: <210995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210995#issuecomment-1383685102
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nameValuePair is how this function (and related ones) are used all across nixpkgs. erasing that from the example may actually increase confusion because this very common pattern is no longer reflected in documentation.

Thank you, that's good point.
What about leaving function description as is and just use updated example ?
