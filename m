From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Wed, 28 Jul 2021 13:08:31 +0000
Message-ID: <130872.c888294834@nixpkgs.nixlore.dev>
In-Reply-To: <130872@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#issuecomment-888294834
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu wdyt now?
The case split for the version is in `linux_testing`.
The one in `linuxPackages_testing` is just to keep the `recurseIntoAttrs` in the same state as before.
