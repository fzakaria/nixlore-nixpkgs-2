From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-swag: 1.6.7 -> 1.7.1
Date: Tue, 25 Jan 2022 07:52:42 +0000
Message-ID: <137590.c1020900542@nixpkgs.nixlore.dev>
In-Reply-To: <137590@nixpkgs.nixlore.dev>
References: <137590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137590#issuecomment-1020900542
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StephenWithPH actually, after re-reading the logs I believe the problem is that the bot is expecting `rev = "v1.6.7";` but instead it is getting `rev = "df209afeed2334a97c83aff34ea7abcad85c31f6";` I have feeling you might need one PR with updating `rev` to use a tag instead of a hash, before it will start to work.
