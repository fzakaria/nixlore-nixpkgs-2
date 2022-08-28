From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp crashes complaining on missing icons
Date: Sun, 28 Aug 2022 07:21:38 +0000
Message-ID: <163107.c1229397386@nixpkgs.nixlore.dev>
In-Reply-To: <163107@nixpkgs.nixlore.dev>
References: <163107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163107#issuecomment-1229397386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is likely caused by something we are doing (e.g. compiling GLib with internal MIME implementation and the idiosyncratic package composition).
