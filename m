From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: remove ``? null``
Date: Thu, 12 May 2022 05:28:13 +0000
Message-ID: <172200.c1124544662@nixpkgs.nixlore.dev>
In-Reply-To: <172200@nixpkgs.nixlore.dev>
References: <172200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172200#issuecomment-1124544662
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about removing the assertions. Might wanna keep them to prevent someone trying to enablr features during bootstrap?

I think the packages are `null` when undefined? Or what are they when undefined? Will it maybe cause eval errors?
