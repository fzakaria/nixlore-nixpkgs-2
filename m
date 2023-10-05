From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
Date: Thu, 05 Oct 2023 03:18:48 +0000
Message-ID: <254807.c1747973711@nixpkgs.nixlore.dev>
In-Reply-To: <254807@nixpkgs.nixlore.dev>
References: <254807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254807#issuecomment-1747973711
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if messing around with the `stateVersion` has screwed my instance of NixOS, but now I do not get any warning while rebuilding, even after reverting the stateVersion back to `23.05`. But earlier, when my `stateVersion` was untouched at `23.05`, I had to manually add the option to disable.
