From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.3.1 -> 1.3.2
Date: Wed, 01 Mar 2023 18:11:58 +0000
Message-ID: <209062.c1450631722@nixpkgs.nixlore.dev>
In-Reply-To: <209062@nixpkgs.nixlore.dev>
References: <209062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209062#issuecomment-1450631722
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this honestly sounds like something that shouldn't be done in the package but in a module. that module could be as simple as making sure the autostart file is correct and regenerating it if not. perhaps syncthingtray could come with an option to just generate the file and exit immediately to facilitate this?
