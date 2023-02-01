From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium in container `Fontconfig error: Cannot load default config file: No such file: (null)`
Date: Wed, 01 Feb 2023 16:30:49 +0000
Message-ID: <176081.c1412352587@nixpkgs.nixlore.dev>
In-Reply-To: <176081@nixpkgs.nixlore.dev>
References: <176081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1412352587
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your working with docker tools this should work:
https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1145825623

Or you could clone nixpkgs and apply this patch https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1145903568 to fontconfig and then install whatever package you want to use from your clone.

If not, then you should make sure that those environment variables are set correctly in the context of the binary that you are trying to use.
