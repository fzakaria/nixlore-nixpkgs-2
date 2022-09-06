From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: patch nvcodec to check opengl path
Date: Tue, 06 Sep 2022 19:42:14 +0000
Message-ID: <190023.c1238577670@nixpkgs.nixlore.dev>
In-Reply-To: <190023@nixpkgs.nixlore.dev>
References: <190023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190023#issuecomment-1238577670
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that this patch will clobber the `g_module_error()` output. But in practice this doesn't matter since the only failure modes are "generic failure"  and "g-module check failure". And none of the libraries loaded are g-modules.
