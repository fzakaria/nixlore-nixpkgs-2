From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: substitute awk in filters
Date: Sun, 04 Dec 2022 02:56:21 +0000
Message-ID: <204322.c1336307774@nixpkgs.nixlore.dev>
In-Reply-To: <204322@nixpkgs.nixlore.dev>
References: <204322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204322#issuecomment-1336307774
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested (x86_64-linux) and can confirm this fixes some functionality that was previously broken in aerc: i'm now able to successfully read + reply to a message :+1: 

without this patch, message reading was broken, as you say. thanks for the fix!
