From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGraalvmNativeImage causing overrideAttrs to be ignored
Date: Thu, 16 Mar 2023 16:39:59 +0000
Message-ID: <216787.c1472322930@nixpkgs.nixlore.dev>
In-Reply-To: <216787@nixpkgs.nixlore.dev>
References: <216787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216787#issuecomment-1472322930
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this when trying to override Go packages. Python modules have the `overridePythonAttrs` for this purpose. Maybe other language frameworks should do that too?
