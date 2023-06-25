From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix dynamic linking of gsx on darwin
Date: Sun, 25 Jun 2023 22:06:49 +0000
Message-ID: <239824.r1497203972@nixpkgs.nixlore.dev>
In-Reply-To: <239824@nixpkgs.nixlore.dev>
References: <239824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239824#pullrequestreview-1497203972
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't know anything about darwin and don't have a machine to test, but as the `gsx` and `gs` binaries are identical, it only makes sense that they require the same fixup-treatment.

This of course needs to target staging.

Reviewed-by: apfelkuchen6 <apfelkuchen6@users.noreply.github.com>
