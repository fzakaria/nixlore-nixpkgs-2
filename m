From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: deprecate configure.pathogen
Date: Mon, 13 Jun 2022 13:21:33 +0000
Message-ID: <154814.c1153908015@nixpkgs.nixlore.dev>
In-Reply-To: <154814@nixpkgs.nixlore.dev>
References: <154814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154814#issuecomment-1153908015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the job ofborg-eval fails because of a warning I've added. If I merge this, will it be added to a whitelist ? or should I proceed differently ?

If anything in tree triggers that lib.warn ofborg will fail, yes.
