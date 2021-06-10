From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Thu, 10 Jun 2021 15:27:15 +0000
Message-ID: <126477.c858719725@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-858719725
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this issue with a new .NET project created by `dotnet new console`.
Here's the project including the entire dotnet & omnisharp config:
https://github.com/felschr/omnisharp-nix-issue
