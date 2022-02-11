From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: calcure: init at 1.7
Date: Fri, 11 Feb 2022 01:55:23 +0000
Message-ID: <156003.r879708307@nixpkgs.nixlore.dev>
In-Reply-To: <156003@nixpkgs.nixlore.dev>
References: <156003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156003#pullrequestreview-879708307
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Functions perfectly and the package looks good.
My only suggestion is that you may want to put the `with python3.pkgs` right before the list of build inputs or remove it entirely since it's easy to be confused where `holidays` is coming from.

Reviewed-by: max-niederman <max-niederman@users.noreply.github.com>
