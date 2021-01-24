From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sun, 24 Jan 2021 12:23:12 +0000
Message-ID: <109393.c766339402@nixpkgs.nixlore.dev>
In-Reply-To: <109393@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#issuecomment-766339402
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure why the manual fails to build.

sorry about ignoring the manual build. when i looked at it previously, it was listing something that seemed unrelated, and i thought it's failing in master for some other reason.

the issue is fixed: `<link xlink="https://...`; it should have been `xlink:href`.
