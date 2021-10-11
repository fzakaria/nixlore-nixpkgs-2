From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitlab: Improve support for GitLab Pages
Date: Mon, 11 Oct 2021 00:26:49 +0000
Message-ID: <135926.c939583750@nixpkgs.nixlore.dev>
In-Reply-To: <135926@nixpkgs.nixlore.dev>
References: <135926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135926#issuecomment-939583750
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this.
I finally got around to reviewing this now and it looks mostly good, although AFAICT this doesn't allow for [pages with access control](https://docs.gitlab.com/ee/administration/pages/source.html#access-control) without putting secrets into the store, as is.

If you want me to, I can try to supply a patch for that.
