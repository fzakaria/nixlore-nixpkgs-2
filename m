From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kde: unstable-2022-11-26 -> 0.2.2
Date: Fri, 10 Feb 2023 14:29:04 +0000
Message-ID: <215569.c1425887108@nixpkgs.nixlore.dev>
In-Reply-To: <215569@nixpkgs.nixlore.dev>
References: <215569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215569#issuecomment-1425887108
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script doesn't entirely recreate the installation logic, it mostly justs replaces the user input with environment variables. A problem with using expect is that the script takes numbers, not flavour and accent names. I'm not sure how I'd convert from the list of flavours and accents to the numbers for the input.

I could right a script that converts the environment variables to the numbers, but that would actually involve writing and maintaining more script myself than the current one.
