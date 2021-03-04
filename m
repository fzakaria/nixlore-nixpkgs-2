From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Thu, 04 Mar 2021 00:01:34 +0000
Message-ID: <114507.c790168752@nixpkgs.nixlore.dev>
In-Reply-To: <114507@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#issuecomment-790168752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If $out contains, let's say, spaces, the script would break. But I guess, this will never be the case.

$out cannot contain spaces because the nix store up to that path cannot contain spaces.
