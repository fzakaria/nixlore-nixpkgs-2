From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix does not properly resolve anything if a source with credentials is present
Date: Tue, 17 Oct 2023 17:56:58 +0000
Message-ID: <261051.c1766899520@nixpkgs.nixlore.dev>
In-Reply-To: <261051@nixpkgs.nixlore.dev>
References: <261051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261051#issuecomment-1766899520
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably the best behavior for now, we should probably add a warning that we don't support authenticated sources in nixpkgs.

A PR was made to support it - https://github.com/NixOS/nixpkgs/pull/237926, but unfortunately it was abandoned.
