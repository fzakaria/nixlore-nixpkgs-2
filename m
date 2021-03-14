From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio-filemanager: init at 0.9.10
Date: Sun, 14 Mar 2021 09:00:45 +0000
Message-ID: <116259.c798872265@nixpkgs.nixlore.dev>
In-Reply-To: <116259@nixpkgs.nixlore.dev>
References: <116259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116259#issuecomment-798872265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think we should symlink it to `portfolio-filemanager` since `bin/portfolio` already exists in pkgs.portfolio

It seems unlikely someone's gonna install both `portfolio` and `portfolio-filemanager`. I'd prefer symlinking it to `portfolio`.
