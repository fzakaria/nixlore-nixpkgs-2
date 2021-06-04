From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: 3.1.2 -> 3.2.1
Date: Fri, 04 Jun 2021 07:36:24 +0000
Message-ID: <125598.c854444122@nixpkgs.nixlore.dev>
In-Reply-To: <125598@nixpkgs.nixlore.dev>
References: <125598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125598#issuecomment-854444122
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll continue with this PR tomorrow and I'll have a dig through the podman code then.

Thank you! I expect that podman falls back to the internal seccomp profile (struct) if the file is not present on disk. So maybe this is a real regression, yes.
