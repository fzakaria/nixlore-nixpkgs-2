From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p7zip wrapper reveals password
Date: Tue, 06 Apr 2021 16:48:42 +0000
Message-ID: <118654.c814271865@nixpkgs.nixlore.dev>
In-Reply-To: <118654@nixpkgs.nixlore.dev>
References: <118654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118654#issuecomment-814271865
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this approach for hiding (parts of) CLI is racy in principle, i.e. the original CLI will be visible for a split-second anyway (even with unwrapped 7z directly), but it still seems better to do the imperfect protection anyway.
