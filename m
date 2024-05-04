From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.oci-containers and running podman as user (rootless)
Date: Sat, 04 May 2024 14:32:56 +0000
Message-ID: <259770.c2094222795@nixpkgs.nixlore.dev>
In-Reply-To: <259770@nixpkgs.nixlore.dev>
References: <259770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259770#issuecomment-2094222795
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that this behaviour is intended because oci-containers wants to support both backends (docker and podman)

AFAIK Docker supports rootless for some time now, so it doesn't even have to be podman-specific.
