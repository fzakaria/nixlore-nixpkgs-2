From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mikutter: update to 4.1.2
Date: Wed, 14 Apr 2021 20:13:49 +0000
Message-ID: <114440.c819802232@nixpkgs.nixlore.dev>
In-Reply-To: <114440@nixpkgs.nixlore.dev>
References: <114440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114440#issuecomment-819802232
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this issue, I've created a PR in #119454.

In case mikutter breaks again, I'd also like to add that building from AppImages should be considered a last resort. Aside from the usual arguments for building from source, AppImage binaries would only work on Linux which is problematic for Darwin support. The Darwin build for mikutter is currently broken at the moment due to ruby-gnome packages, but building from source would make it easier to fix.
