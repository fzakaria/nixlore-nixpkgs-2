From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Sat, 05 Mar 2022 08:19:02 +0000
Message-ID: <161158.c1059719535@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1059719535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CI checks that are timing out only run for PRs targeting `master`.

Hrm, the base branch for #161925 was already set to staging, but it is getting the "red X due to timeout".

Also after changing the base branch for this PR to staging I think CI got stuck in a funny state... the "Basic evaluation checks" cancelled after 7 minutes.
