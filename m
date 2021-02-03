From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] pythonPackages.pillow: add patches for CVE-2020-35653, CVE-2020-35654, CVE-2020-35655
Date: Wed, 03 Feb 2021 20:39:44 +0000
Message-ID: <111673.c772807556@nixpkgs.nixlore.dev>
In-Reply-To: <111673@nixpkgs.nixlore.dev>
References: <111673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111673#issuecomment-772807556
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now includes patches for all three listed CVEs. I've had to create a dumb mechanism to fetch the accompanying binary parts of these patches because the tests need their example images to function (and backporting patches without working tests makes me unhappy).
