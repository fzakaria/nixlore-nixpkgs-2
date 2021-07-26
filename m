From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] varnish: bump, add patches for CVE-2021-36740
Date: Mon, 26 Jul 2021 22:33:30 +0000
Message-ID: <131512.c887072078@nixpkgs.nixlore.dev>
In-Reply-To: <131512@nixpkgs.nixlore.dev>
References: <131512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131512#issuecomment-887072078
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval
@ofborg build varnish60 varnish62 varnish63
@ofborg test prometheus-exporters.varnish
