From: "michaelld" <michaelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Tue, 15 Feb 2022 20:50:03 +0000
Message-ID: <160152.c1040779151@nixpkgs.nixlore.dev>
In-Reply-To: <160152@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1040779151
X-GitHub-Login: michaelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI Volk 2.5.1 was recently released that allows for either an external `cpu_features` or the internal version, updated so-as to not require this patch. I don't know what version of `cpu_features` is provided in NixOS, but if it's recent enough to support M1 / ARM64 then update Volk to the current release & use the external `cpu_features`. I have not updated Volk in MacPorts yet due to my heavy workload. I hope to get it in the next week or so.
