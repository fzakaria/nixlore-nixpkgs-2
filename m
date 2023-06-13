From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services keep running after main process exit
Date: Tue, 13 Jun 2023 18:05:18 +0000
Message-ID: <237591.c1589795152@nixpkgs.nixlore.dev>
In-Reply-To: <237591@nixpkgs.nixlore.dev>
References: <237591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237591#issuecomment-1589795152
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected this issue down to this commit: https://github.com/systemd/systemd/commit/ae83e97a51519ca33e70d7ba142cb3ed24212825, which is the backport of this PR: https://github.com/systemd/systemd/pull/27735
