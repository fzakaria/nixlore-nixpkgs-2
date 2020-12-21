From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Mon, 21 Dec 2020 08:44:24 +0000
Message-ID: <106908.c748849829@nixpkgs.nixlore.dev>
In-Reply-To: <106908@nixpkgs.nixlore.dev>
References: <106908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106908#issuecomment-748849829
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now passing `-dynamic-linker` on darwin where it's not supported. See comment / thread: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-748849140
