From: "justsomehumanbeing" <justsomehumanbeing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura throws critical error, yet runs fine, but is not configurable
Date: Sat, 11 Feb 2023 12:56:26 +0000
Message-ID: <201507.c1426760883@nixpkgs.nixlore.dev>
In-Reply-To: <201507@nixpkgs.nixlore.dev>
References: <201507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201507#issuecomment-1426760883
X-GitHub-Login: justsomehumanbeing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could resolve the error a few days ago.
It was due to the line 
`set font 16`
in my zathurarc. It expected a string like `"monospace 16"`.
I will still report the fact that an unexpected command causes a critical error upstream (to pwmt).

Thank you.
