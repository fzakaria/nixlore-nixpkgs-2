From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: 1.1.1l -> 1.1.1m
Date: Sat, 18 Dec 2021 14:17:41 +0000
Message-ID: <150733.c997208806@nixpkgs.nixlore.dev>
In-Reply-To: <150733@nixpkgs.nixlore.dev>
References: <150733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150733#issuecomment-997208806
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:point_up: and of course, this corresponds to the entry in the release notes "Fixed random API for MacOS prior to 10.12". Suspect we can drop that patch.

(perhaps conditionally if version >= `m`? am considering overridden versions...)
