From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparrow: 1.7.1 -> 1.7.3
Date: Thu, 09 Mar 2023 17:37:43 +0000
Message-ID: <216893.c1462479869@nixpkgs.nixlore.dev>
In-Reply-To: <216893@nixpkgs.nixlore.dev>
References: <216893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216893#issuecomment-1462479869
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke the udev rules when I added `buildFHSUserEnv.` That's now fixed. I also noticed that I was getting the udev rules from an outdated version of HWI. So now the package gets the udev rules from the HWI package passed in as an input.
