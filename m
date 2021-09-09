From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 11:09:58 +0000
Message-ID: <137124.r750186870@nixpkgs.nixlore.dev>
In-Reply-To: <137124@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#pullrequestreview-750186870
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, I suspect the `$unitsToDo{$_}++ foreach split('\n', read_file(...) // '"")` could be made a helper sub, but maybe not worth it...
