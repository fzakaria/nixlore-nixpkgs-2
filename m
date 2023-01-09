From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flexget: add package option
Date: Mon, 09 Jan 2023 09:10:08 +0000
Message-ID: <209747.c1375303580@nixpkgs.nixlore.dev>
In-Reply-To: <209747@nixpkgs.nixlore.dev>
References: <209747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209747#issuecomment-1375303580
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, you'll need to use `mkPackageOptionMD` instead. `mkPackageOption` is now only for external modules that haven't been migrated yet.
