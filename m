From: "tehmatt" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] functiontrace: add functiontrace-server dependency
Date: Sat, 15 Apr 2023 04:25:59 +0000
Message-ID: <224570.c1509497800@nixpkgs.nixlore.dev>
In-Reply-To: <224570@nixpkgs.nixlore.dev>
References: <224570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224570#issuecomment-1509497800
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'll resolve that.  I suspect this approach should take precedence.  
How do we generally feel about breaking changes (moving packages)?

Actually, I wonder if it's simplest to merge this package in, then delete the `pythonPackage` ones.
