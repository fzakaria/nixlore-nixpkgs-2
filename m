From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: file to propagatedBuildInput
Date: Wed, 30 Jun 2021 02:46:32 +0000
Message-ID: <128474.c871054895@nixpkgs.nixlore.dev>
In-Reply-To: <128474@nixpkgs.nixlore.dev>
References: <128474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128474#issuecomment-871054895
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why isn't wrapProgram used here?
> 
> @ofborg eval

one reason not to use wrapProgram is that if the perl module is imported from perl, then the bin wrapper won't be utilized anyway. At least, this is a concern in the python ecosystem.
