From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Thu, 09 Jan 2025 12:59:22 +0000
Message-ID: <256270.c2580095425@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#issuecomment-2580095425
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it'd be at least okay to have this too but I really wouldn't want people to rely on this when better alternatives exist tbh.

Ideally though, you should never need to manually touch packages to update them anyways and should always have an automated updater do it for you. In that case it doesn't matter whether it's 2, 3 or more fields you need to touch because the script will just do it for you.
