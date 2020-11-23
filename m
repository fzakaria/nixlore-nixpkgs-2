From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Melt is missing in `bin` directory of Shotcut
Date: Mon, 23 Nov 2020 14:31:53 +0000
Message-ID: <104666.c732198881@nixpkgs.nixlore.dev>
In-Reply-To: <104666@nixpkgs.nixlore.dev>
References: <104666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104666#issuecomment-732198881
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report, you are right, export is broken. But `melt` was also not included in $out/bin in older versions, so I guess there is a path to mlt missing somewhere, so shotcut does not find melt. We have to find out where.
