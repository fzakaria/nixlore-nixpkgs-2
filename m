From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: show supported and requested platforms when check meta fails
Date: Fri, 24 Mar 2023 07:34:11 +0000
Message-ID: <213780.c1482374629@nixpkgs.nixlore.dev>
In-Reply-To: <213780@nixpkgs.nixlore.dev>
References: <213780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213780#issuecomment-1482374629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Platforms became more complicated after #212939

Note: platform patterns have been around for over four years, since before #37395.  But before #212939 you couldn't use them in `meta.[bad]platforms`, which prevented us from setting defaults (like `systemdSupport` for `pkgsStatic.*`) accurately.
