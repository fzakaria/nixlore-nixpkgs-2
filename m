From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `fetchPijul`
Date: Mon, 03 May 2021 15:06:16 +0000
Message-ID: <121526.c831321141@nixpkgs.nixlore.dev>
In-Reply-To: <121526@nixpkgs.nixlore.dev>
References: <121526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121526#issuecomment-831321141
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort of a chicken and egg problem.

My use case is for libraries. I want to start using pijul exclusively for source control for projects I control, therefore pulling source via say niv would require a fetchpijul to exist somewhere and nixpkgs seemed like the most likely place.

It feels like a common theme that folks would be keen to use it over git if there were less friction and more integration options.
