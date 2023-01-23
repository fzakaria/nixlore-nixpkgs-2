From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Mon, 23 Jan 2023 13:56:51 +0000
Message-ID: <211951.c1400392652@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1400392652
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_yes_, that _would_ work, however I think we should still give the option to disable pie for single go packages, either by respecting the Nix hardening flags or only setting the `-buildmode=pie` flag if none of the user-provided flags starts with `-buildmode`
