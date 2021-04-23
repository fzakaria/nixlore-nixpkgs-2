From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Fri, 23 Apr 2021 21:18:05 +0000
Message-ID: <103997.c825930709@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-825930709
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's related, but `appimageTools.extractType2` and `appimageTools.wrapType2` still accept only `name` instead of `pname` and `version`.

Sometimes many appimages has no info about version. It is a bit hardcore to update.

Also `name` is a bit more, ehr, hardcoded in appimageTools.
