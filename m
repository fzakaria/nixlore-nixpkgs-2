From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add easystroke to available packages
Date: Mon, 28 Jun 2021 15:50:26 +0000
Message-ID: <128513.r694098315@nixpkgs.nixlore.dev>
In-Reply-To: <128513@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513#pullrequestreview-694098315
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Thank you for your contribution. I will use the [Contributing guidelines](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages) to help you bring it up to Nixpkgs code standards.

In particular, some of these patches seem unnecessary. It's also not clear at all who wrote them and why, and they don't seem (?) to have been contributed upstream. If they have been, you should get them using `fetchpatch`. If they haven't, you should give a quick explanation of why they are needed using a comment in the nix file.

Your commit message should read "easystroke: init at 0.6.0"

This derivation also lacks metadata, in particular, description, license, and maintainer are required. Please refer to [this bit of the manual](https://nixos.org/manual/nixpkgs/stable/#chap-meta). Please also add yourself as a maintainer using a separate commit.
