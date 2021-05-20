From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit: Fails to build since deterministically built gcc PR merge
Date: Thu, 20 May 2021 20:59:16 +0000
Message-ID: <123685.c845472792@nixpkgs.nixlore.dev>
In-Reply-To: <123685@nixpkgs.nixlore.dev>
References: <123685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123685#issuecomment-845472792
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @baloo I don't understand what deleting that `cc = gcc;` line is about. It seems wrong, but I'm not sure reverting is now right. Thoughts?

that ... was not on purpose. This is definitely a mistake, there is no reason to do that.
