From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM integration does not allow per-application configuration
Date: Mon, 23 Oct 2023 12:32:48 +0000
Message-ID: <256342.c1775091648@nixpkgs.nixlore.dev>
In-Reply-To: <256342@nixpkgs.nixlore.dev>
References: <256342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256342#issuecomment-1775091648
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, you can't have `pam_u2f` as `sufficent` for sudo while having it as `required` for login.

This is now possible using experimental options introduced in https://github.com/NixOS/nixpkgs/pull/255547. If you have more thoughts on how you would like `security.pam` to work, please share on [the Discourse thread](https://discourse.nixos.org/t/what-do-you-want-from-pam-security-pam-in-nixos/33265).
