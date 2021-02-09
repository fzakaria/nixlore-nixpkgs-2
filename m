From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add support for debuginfod
Date: Tue, 09 Feb 2021 03:42:13 +0000
Message-ID: <112455.c775638166@nixpkgs.nixlore.dev>
In-Reply-To: <112455@nixpkgs.nixlore.dev>
References: <112455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112455#issuecomment-775638166
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too sure why that generates a derivation all that different to be honest. Debuginfod is set to false, I did not expect to trigger a system-wide rebuild.

Should I go to change base branch to staging-next then?
