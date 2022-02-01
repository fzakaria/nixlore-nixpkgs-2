From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:49:53 +0000
Message-ID: <157693.r869786738@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#pullrequestreview-869786738
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just a few comments on the module since we have no clue about ruby packaging. honestly not enthused by copying the entire thing from the store into cwd, other ruby applications (eg mastodon) set their cwd to `package` instead. could this be done here as well and avoid the copy?
