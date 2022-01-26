From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot send mail
Date: Wed, 26 Jan 2022 17:39:11 +0000
Message-ID: <156480.c1022433784@nixpkgs.nixlore.dev>
In-Reply-To: <156480@nixpkgs.nixlore.dev>
References: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480#issuecomment-1022433784
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PhilippWoelfel As I assume fail2ban is reading log files it could probably be attacked through attacker-controlled data like user-agent strings in there. Considering it's written in python and probably not doing too bad things with them its relatively unlikely that this will happen I think. Though it may be vulnerable if the python interpreter has vulnerabilities.
