From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Mon, 07 Nov 2022 10:40:16 +0000
Message-ID: <199231.c1305414175@nixpkgs.nixlore.dev>
In-Reply-To: <199231@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#issuecomment-1305414175
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we don't want to add it to a wrapper all the time there is none. Optional wrappers just to populate PATH are overkill.

maybe I should add a `withFfmpeg = false;` argument, so that if anyone wants to build manually they can do it?
