From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 01 Aug 2025 13:27:07 +0000
Message-ID: <146608.c3144595280@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3144595280
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can also be configured to ask git for the modified files instead of managing its own cache, iirc.

I expect this to be significantly faster. No need to re-`stat` everything when git has already done that work.
