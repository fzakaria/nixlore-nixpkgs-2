From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: patch CVE-2021-33815 and CVE-2021-38114
Date: Mon, 16 Aug 2021 19:32:59 +0000
Message-ID: <134274.c899765491@nixpkgs.nixlore.dev>
In-Reply-To: <134274@nixpkgs.nixlore.dev>
References: <134274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134274#issuecomment-899765491
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a brief explore suggests 3.4.8 would be vulnerable to CVE-2021-38114 too so we should probably add it to `knownVulnerabilities` there assuming nobody's going to fix it.

The code affected by CVE-2021-33815 is too recent for 3.x to be vulnerable I think.
