From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nomachine-client: 6.12.3 -> 7.0.211
Date: Sat, 30 Jan 2021 20:12:05 +0000
Message-ID: <111296.c770274039@nixpkgs.nixlore.dev>
In-Reply-To: <111296@nixpkgs.nixlore.dev>
References: <111296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111296#issuecomment-770274039
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally, we don't commit any major changes to stable, but sometimes it has to be done - for example when there's a security issue which is only solved in a major update or the old version becomes unavailable, like with NoMachine. In this case, it's also completely isolated, since no other packages are dependent on NoMachine.
