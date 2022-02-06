From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Sun, 06 Feb 2022 01:24:05 +0000
Message-ID: <158245.c1030728835@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1030728835
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu before adding `alsa-utils` in my config, the widget did not appear in the first place. Now that I added it, it does appear, which is a step forward. However, I get a `nil` value for the volume.

I'm using the latest NixOS, and there is a problem currently with `amixer`. You can read about the issue [here](https://github.com/NixOS/nixpkgs/pull/157352). The pull request was merged to master, but still did not land in `nixpkgs`, as the merge happened only 3 days ago.

However, I understand that you cannot just add the change without verifying that it works.

I can wait until I get the fix for `amixer`, and test it and notify you.
