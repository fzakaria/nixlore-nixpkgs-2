From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Mon, 30 Aug 2021 23:19:16 +0000
Message-ID: <136100.c908773025@nixpkgs.nixlore.dev>
In-Reply-To: <136100@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#issuecomment-908773025
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I'm of the opinion we should stick with the standard outputs we have for documentation: `doc`, `devdoc` and `man`.

This way you either keep somebody unhappy by omitting their favorite format, or will force somebody to download useless format (pdf's are quite big) over poor internet connection/into small drive. Was there, not fun.

So my idea is to make things as granular as possible. Maybe we should discuss alternative approach with Nix function?
