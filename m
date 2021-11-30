From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add override for newer version
Date: Tue, 30 Nov 2021 01:38:46 +0000
Message-ID: <147780.c982199085@nixpkgs.nixlore.dev>
In-Reply-To: <147780@nixpkgs.nixlore.dev>
References: <147780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147780#issuecomment-982199085
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would probably be easiest to do do `meta = builtins.removeAttrs ShellCheck.meta [ "hydraPlatforms" ]` in the shellcheck derivation for now.
