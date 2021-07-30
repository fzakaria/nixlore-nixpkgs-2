From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 12:18:54 +0000
Message-ID: <126477.c889855029@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889855029
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `"msbuild": { "useBundledOnly": true }` to my `omnisharp.json` like suggested in the error message doesn't seem to have any effect. I'm still getting the same error.
Looks like mono is out of date, though. The error says it needs mono 6.13 while nixpkgs currently ships with 6.12.
UPDATE: interesting, mono 6.13 doesn't even been released as far as I can see. The error message must be wrong.
