From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 25 Nov 2021 12:43:49 +0000
Message-ID: <125948.c979182414@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-979182414
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good on a first glance, but I'm too tired to say for sure tonight and will have a closer look tomorrow. Could you squash all the warning stuff into a single commit, and add appropriate "Fixes:" lines to your commit messages please?

I have reordered and squashed the commits so there is one commit per topic, added which issues they fix and moved the emitted warning from `stdout` to `stderr`.
