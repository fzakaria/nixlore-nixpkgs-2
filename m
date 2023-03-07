From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hugin crashes
Date: Tue, 07 Mar 2023 09:43:27 +0000
Message-ID: <218452.c1457857937@nixpkgs.nixlore.dev>
In-Reply-To: <218452@nixpkgs.nixlore.dev>
References: <218452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218452#issuecomment-1457857937
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for your report.

I haven‘t found any reference for addr2line in hugins source code. It also runs for me without it. Maybe it is needed by some dependency. However if this fixes stuff I am for adding it in the wrapper.

I cannot replicate the other issue, it works just fine for me. It looks like you are running NixOS stable. Have you testet the current version from unstable? In case unstable works we should backport it to stable.
