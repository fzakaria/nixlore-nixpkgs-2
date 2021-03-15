From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme nixos test failure in apache httpd test cases
Date: Mon, 15 Mar 2021 19:24:12 +0000
Message-ID: <114751.c799690082@nixpkgs.nixlore.dev>
In-Reply-To: <114751@nixpkgs.nixlore.dev>
References: <114751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114751#issuecomment-799690082
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added some tests for the resulting file's permissions. Also I would like to highlight the work @aneeshusa did a while back in [this PR & comment](https://github.com/NixOS/nixpkgs/pull/101726#issuecomment-716275249) to determine where/what permissions lego applies to files.

0023 was a bit stingy on my part from the beginning. It should've stayed as 0022 all along ;P
