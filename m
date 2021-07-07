From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-ams: init at 2.8.3
Date: Wed, 07 Jul 2021 16:42:46 +0000
Message-ID: <129423.c875759004@nixpkgs.nixlore.dev>
In-Reply-To: <129423@nixpkgs.nixlore.dev>
References: <129423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129423#issuecomment-875759004
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There already has been another approach on adding certain sandboxing levels/hardening profiles in https://github.com/NixOS/nixpkgs/pull/87661, and I still think we shouldn't ship "sandboxing levels", but do this granular and per service - also to avoid sudden breakages if there's a new sandboxing options and we want to add it to this list.

Please apply that list explicitly to the `hp-ams` service unit, instead of generalizing it.
