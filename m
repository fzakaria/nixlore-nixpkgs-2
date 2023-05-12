From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf hook: propagate patchelf failure
Date: Fri, 12 May 2023 12:44:22 +0000
Message-ID: <231465.c1545687929@nixpkgs.nixlore.dev>
In-Reply-To: <231465@nixpkgs.nixlore.dev>
References: <231465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231465#issuecomment-1545687929
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do we guarantee we don't call this for non-ELF now? Do we guard all callsites by "isELF" ?
