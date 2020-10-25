From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Sun, 25 Oct 2020 00:27:28 +0000
Message-ID: <101604.r516315529@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#pullrequestreview-516315529
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution. Only had a brief look at this would like you to take a moment to reformat the changes in this PR.

You seem to be mixing tabs and spaces whereas we are (mostly) only using spaces in this repository. Usually these settings can be automatically applied by your editor (so you can keep on pressing TAB but still emit the correct number of spaces) by telling your to read `editorconfig` files. There are a lot of plugins available for most of the common editors: https://editorconfig.org/#download

Furthermore you can probably squash all of the changes into one commit that follows our [commit style guide](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).
In your case this is likely something like this:
```
nixos/security/pam: support fscrypt

This PR adds support for doing XYZ using fscrypt in combination with PAM. This is desireable because reasons ….
```
