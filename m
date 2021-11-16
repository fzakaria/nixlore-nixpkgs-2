From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Tue, 16 Nov 2021 20:09:45 +0000
Message-ID: <146157.c970639086@nixpkgs.nixlore.dev>
In-Reply-To: <146157@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#issuecomment-970639086
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with the diff and tested mani and it does work now with git not installed, thankyou. I thought that's what `buildInputs` was for? how do I know in the future when to use buildInputs and when to wrap with wrapProgram?

Commits squashed and message updated.

Also updated the completions to use `installShellCompletion` instead of what I copied previously

again, thank you for the review.
