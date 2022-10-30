From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msrtool: Make the tool available only on x86 Linux
Date: Sun, 30 Oct 2022 01:16:50 +0000
Message-ID: <198416.r1161053093@nixpkgs.nixlore.dev>
In-Reply-To: <198416@nixpkgs.nixlore.dev>
References: <198416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198416#pullrequestreview-1161053093
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good to me, but please rework the commit message a little. The title should be a statement and the description could be more specific.

Suggestion:
```
msrtool: Make the tool only available on x86 Linux

MSRs are x86 specific and thus it doesn't make sense to build the tool for other architectures.
```
