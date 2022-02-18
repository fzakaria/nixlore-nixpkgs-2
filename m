From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail generating invalid script when Fish is in use
Date: Fri, 18 Feb 2022 00:29:52 +0000
Message-ID: <160389.c1043673940@nixpkgs.nixlore.dev>
In-Reply-To: <160389@nixpkgs.nixlore.dev>
References: <160389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160389#issuecomment-1043673940
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I start it from `bash` without setting `SHELL=/run/current-system/sw/bin/bash` I get the same error, but if I set `SHELL=/run/current-system/sw/bin/bash` once inside bash it works correctly. Same thing from Fish, if I set SHELL it also works fine.
