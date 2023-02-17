From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Fri, 17 Feb 2023 14:24:12 +0000
Message-ID: <215316.c1434720328@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1434720328
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we mark `fragments` as broken?  It's trying to patch `transmission` which fails to apply now.  (otherwise it would build but no idea if it would work)

`torrential` breaks also, and it has maintainers which we haven't pinged (?): @xiorcale @davidak @bobby285271.
