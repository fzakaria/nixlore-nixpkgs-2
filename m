From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Fri, 24 Feb 2023 12:33:00 +0000
Message-ID: <217843.c1443623780@nixpkgs.nixlore.dev>
In-Reply-To: <217843@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#issuecomment-1443623780
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vlaci haven't forgotten you, I was reading docs and trying to figure out what to do. :)

I don't have a library usecase for jefferson. I only know of binwalk and unblob, which both just call the executable. And jefferson README calls it a tool.

Plus the manual states:
> [...] The main purpose of this function [(buildPythonApplication)] is to build a Python package where one is interested only in the executables, and not importable module. [...]

=> I will convert it to application, like you suggested.
