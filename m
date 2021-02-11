From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: disable runtime cpu detection on darwin
Date: Thu, 11 Feb 2021 12:27:20 +0000
Message-ID: <112685.c777417832@nixpkgs.nixlore.dev>
In-Reply-To: <112685@nixpkgs.nixlore.dev>
References: <112685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112685#issuecomment-777417832
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's also not implemented on Darwin, so no reason to keep it enabled there.

I don't disagree but is there a reason to disable it (does it e.g. cause some issues)? And it would be nice if we could add a brief comment in the source-code to explain/document why we're disabling it for Darwin.

Otherwise it LGTM.
