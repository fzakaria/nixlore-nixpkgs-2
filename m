From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: fix client tls support
Date: Sun, 18 Jun 2023 03:22:43 +0000
Message-ID: <238076.rc1233182005@nixpkgs.nixlore.dev>
In-Reply-To: <238076.rc1233168531@nixpkgs.nixlore.dev>
References: <238076@nixpkgs.nixlore.dev> <238076.rc1233168531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238076#discussion_r1233182005
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncplay/trusted_certificates.patch b/pkgs/applications/networking/syncplay/trusted_certificates.patch
> @@ -0,0 +1,12 @@
> +diff --git a/syncplay/client.py b/syncplay/client.py

possibly? but if I were upstream, I probably wouldn't accept it; it's only needed because of a patch we have to certifi in nixpkgs (see https://github.com/NixOS/nixpkgs/pull/238091)
