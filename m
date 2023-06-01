From: "lukovdm" <lukovdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.clion: `$LD_LIBRARY_PATH` leaks into projects as path to search libraries to link
Date: Thu, 01 Jun 2023 18:01:38 +0000
Message-ID: <141593.c1572541382@nixpkgs.nixlore.dev>
In-Reply-To: <141593@nixpkgs.nixlore.dev>
References: <141593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141593#issuecomment-1572541382
X-GitHub-Login: lukovdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has there been an update on this? I am trying to use prettier in Webstorm and all other tools to have needed the `LD_LIBRARY_PATH` to be reset, if I want to run them. But this is not possible for prettier. I suspect that it would work with `LD_LIBRARY_PATH` unset.
