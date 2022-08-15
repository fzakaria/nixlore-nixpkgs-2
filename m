From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Mon, 15 Aug 2022 15:25:46 +0000
Message-ID: <185664.c1215152954@nixpkgs.nixlore.dev>
In-Reply-To: <185664@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#issuecomment-1215152954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all of them are doing it wrong. When new parts are added to phases like fixupPhase then they wouldn't be executed here and silently ignored. 

> Is this just an opinion?

No, this is common consensus.

see https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/reviewing-contributions.chapter.md?plain=1#L106
