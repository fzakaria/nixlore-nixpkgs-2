From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Tue, 28 Feb 2023 12:10:33 +0000
Message-ID: <207766.c1448075633@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1448075633
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I have opted for option 2 and packaged each electron release with the latest available chromium release that is matching three out of four parts version tuple.

I will add a warning to the nix expression when the packaged chromium version is older than the one used by upstream.

This can be improved in a followup PR.
