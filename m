From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtual console font when hidpi is set to true gets reset to small default
Date: Tue, 01 Jun 2021 10:53:05 +0000
Message-ID: <125109.c852028432@nixpkgs.nixlore.dev>
In-Reply-To: <125109@nixpkgs.nixlore.dev>
References: <125109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125109#issuecomment-852028432
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same happens for me with intel graphics. The console font is nice and big initially when entering the password for disk encryption. Then it continues booting and once the display manager is started, the console font is reset to a tiny size.

Adding i915 to the initial modules list does not work, btw.
