From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 07 Mar 2021 04:22:36 +0000
Message-ID: <102547.c792201420@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-792201420
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if `context.modules` becomes an array then that won't work anyway. we would need a way to exclude the default modules from the array, either by filtering them out or just providing a way to override instead of merge the array (i prefer the second, it's much cleaner).

until that becomes the case, something like your `_enable` proposal might work.
