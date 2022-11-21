From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Mon, 21 Nov 2022 03:57:13 +0000
Message-ID: <201453.c1321431219@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#issuecomment-1321431219
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the generic builder was indeed generally useful, I would agree that splitting it out makes sense, but in all likelihood if someone is going to be overriding anything, they would simply override `wlroots_0_xx' instead.

I’ll leave this for a couple of days to give anyone a chance to raise objections and otherwise merge it soon.
