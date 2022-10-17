From: "mktip" <mktip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 13:59:30 +0000
Message-ID: <196149.c1280909088@nixpkgs.nixlore.dev>
In-Reply-To: <196149@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#issuecomment-1280909088
X-GitHub-Login: mktip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mostly looks good
> 
> IDK if I would wrap in less though since it probably picks up $PAGER?
> Most systems have less or a $PAGER set already

Hmm, the thing is the original application is directly calling `less` and `clear`, but I would see why its not really needed given most systems already have both. Shall I remove the wrap?
 
(original source use of `less`): https://github.com/bensadeh/circumflex/blob/4af60b5e88c61ebd265bcb2353a61aac8900afbf/cli/cli.go#L32
