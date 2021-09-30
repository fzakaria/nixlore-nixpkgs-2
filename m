From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gocryptfs: mounting as non-root broken
Date: Thu, 30 Sep 2021 16:04:37 +0000
Message-ID: <139939.c931458595@nixpkgs.nixlore.dev>
In-Reply-To: <139939@nixpkgs.nixlore.dev>
References: <139939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139939#issuecomment-931458595
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yes, it solves my issue. I was also able to mount via the `fileSystems` option with the fix applied, so I went ahead and opened a PR at #140057
