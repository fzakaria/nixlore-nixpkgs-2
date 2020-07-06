From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 5.26.0 -> 5.27.0
Date: Mon, 06 Jul 2020 08:35:28 +0000
Message-ID: <92361.c654096344@nixpkgs.nixlore.dev>
In-Reply-To: <92361@nixpkgs.nixlore.dev>
References: <92361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92361#issuecomment-654096344
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This LGTM but I haven't used Monit in ages so I can't test it. I did notice in the [changelog](https://mmonit.com/monit/changes/) that it no longer does TLS1 auto detection which might be breaking but is definitely a good idea.
@7c6f434c shall we just merge?
