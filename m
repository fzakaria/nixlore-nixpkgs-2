From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Fri, 09 Jul 2021 12:48:07 +0000
Message-ID: <129669.c877161912@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-877161912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or perhaps use some less problematic python version in the bootstrapping phase?

EDIT: I mean, it seems to have worked fine until the last version bump.  As a bonus I suspect we wouldn't rebuild all stdenvs every time the default python needs a patch (though a big rebuild is still unavoidable).
