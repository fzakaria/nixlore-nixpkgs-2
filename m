From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make openFirewall options to false for NixOS services
Date: Sat, 10 Dec 2022 02:37:32 +0000
Message-ID: <204618.c1344987233@nixpkgs.nixlore.dev>
In-Reply-To: <204618@nixpkgs.nixlore.dev>
References: <204618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204618#issuecomment-1344987233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to revert the avahi setting because it completely breaks the service and renders it in its default setting not usable even when only wanting to discover network devices without publishing.

#205399
