From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot send mail
Date: Wed, 26 Jan 2022 17:09:17 +0000
Message-ID: <156480.c1022407272@nixpkgs.nixlore.dev>
In-Reply-To: <156480@nixpkgs.nixlore.dev>
References: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480#issuecomment-1022407272
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 
> we should really try to harden fail2ban as much as possible as attacks against it could be quite catastrophic

I'm not sure I understand this. I thought the whole point of sandboxing a service is to protect the system from the service, and not the other way around. That's usually necessary, if the service can be attacked by the outside world, which is not the case for fail2ban. The only way it can be compromised is if the system is already compromised, or if the source code is compromised. So I don't see why it's more important to sandbox fail2ban than any other systemd service. But I'm not a security or systemd expert, so perhaps I'm missing something...?
