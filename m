From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd: add verbose option
Date: Mon, 01 Feb 2021 01:21:48 +0000
Message-ID: <108294.c770499383@nixpkgs.nixlore.dev>
In-Reply-To: <108294@nixpkgs.nixlore.dev>
References: <108294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108294#issuecomment-770499383
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great, thank you! As for @kanashimia's comment, another option would be to read the `quiet` flag off `/proc/cmdline` and act based on that as it allows you to dynamically switch things on/off.
