From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xorg.libXaw3d removal
Date: Mon, 10 Oct 2022 10:00:09 +0000
Message-ID: <195254.r1135765464@nixpkgs.nixlore.dev>
In-Reply-To: <195254@nixpkgs.nixlore.dev>
References: <195254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195254#pullrequestreview-1135765464
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but I am not sure about the opinion from the other maintainers here.

Even if we don't end up removing `Xorg.libXaw3d`, I would like to proceed with the removal of timedoctor. It seems the package simply isn't working (it is marked with `meta.broken = true` anyway), so a separate PR for its removal would be nice to have.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
