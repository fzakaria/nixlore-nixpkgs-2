From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/wait-ofborg.yml: double timeout if base branch is staging
Date: Mon, 03 Aug 2020 09:27:34 +0000
Message-ID: <94584.c667915202@nixpkgs.nixlore.dev>
In-Reply-To: <94584@nixpkgs.nixlore.dev>
References: <94584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94584#issuecomment-667915202
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc There is currently a bug/feature? In the github api that does not show pending third-party checks. They are only shown once finished. One hack could be to just check shown as finished, than `Waiting for ofborg` would finish earlier.
