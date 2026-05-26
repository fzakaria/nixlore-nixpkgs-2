From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 26 May 2026 20:15:07 +0000
Message-ID: <205690.c4548409826@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4548409826
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Good point. I was sure that it's stdenv that parses .attrs.json to load it back into the shell.
I guess, then I would just prefer for us to not pack JSON in JSON string or write unnecessary temporary files during builds, like in https://github.com/NixOS/nixpkgs/pull/524404
