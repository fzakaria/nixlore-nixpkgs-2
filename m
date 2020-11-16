From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd for aarch64 is broken on latest unstable
Date: Mon, 16 Nov 2020 20:38:08 +0000
Message-ID: <102751.c728313760@nixpkgs.nixlore.dev>
In-Reply-To: <102751@nixpkgs.nixlore.dev>
References: <102751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102751#issuecomment-728313760
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> commit ff7792dd0568bec57c600bfbc7e1739d3d28e88b, where rspamd was updated from 2.5 to 2.6.

Sorry, looks like I broke it in PR #100207. I didn't notice the failure, probably because it showed as a grey dot instead of a red cross :x:: https://github.com/NixOS/nixpkgs/pull/100207/checks?check_run_id=1237412226

I'm not sure why that is, perhaps because it has both a build failure in the output (same one as you see), AND an evaluation failure

> The following builds were skipped because they don't evaluate on aarch64-linux: rspamd.passthru.tests
