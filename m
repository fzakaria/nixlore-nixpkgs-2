From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Mon, 25 Jan 2021 20:17:19 +0000
Message-ID: <110473.c767086347@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-767086347
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the problem is the bind mount info that's stored inside the container points to both toolbox and glibc, both of which paths will change on system upgrade.
