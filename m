From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: pass python dependencies directly
Date: Thu, 24 Jun 2021 10:39:47 +0000
Message-ID: <128000.c867531718@nixpkgs.nixlore.dev>
In-Reply-To: <128000@nixpkgs.nixlore.dev>
References: <128000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128000#issuecomment-867531718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent quite a lot of time getting told I was doing it wrong

You were, because you were trying to use `python3Packages` in a Python module. But then you turned it into an application. Now it's not wrong but advised against.
