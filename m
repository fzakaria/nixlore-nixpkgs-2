From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Tue, 06 Aug 2024 19:11:24 +0000
Message-ID: <258371.c2271967113@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-2271967113
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not the same issue as OP's, but since this page comes up as the first thing on search engines and the symptoms are very similar, another issue with the same error message will be fixed in the next systemd release: https://github.com/systemd/systemd/pull/32612. tldr; `Type = simple` with `LoadCredential` is unreliable and `Type = exec` should be used instead.
