From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add mdformat plugins
Date: Fri, 09 Feb 2024 12:48:42 +0000
Message-ID: <241266.c1935872107@nixpkgs.nixlore.dev>
In-Reply-To: <241266@nixpkgs.nixlore.dev>
References: <241266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241266#issuecomment-1935872107
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason you use `buildInputs` rather than `propagatedBuildInputs`? See #287074. 

At the time, I was learning how to package Python apps properly. So basically mistakes on my part.

> Why are the commit messages not prefixed with `python311Packages.`? 

I was not aware, again, at that time. Newer packages I have contributed related to Python has now that format.

> I'm fixing this mess in https://github.com/NixOS/nixpkgs/pull/287103. This PR should never have been merged!

Thank you for your work and for fixing the issues and improving the `withPlugins` code. Even if you consider this PR a mess, it brought to the table useful tooling (albeit with errors, I do agree).
