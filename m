From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help wanted: implicit declaration of function
Date: Fri, 04 Jul 2025 15:11:28 +0000
Message-ID: <91609.c3036642580@nixpkgs.nixlore.dev>
In-Reply-To: <91609@nixpkgs.nixlore.dev>
References: <91609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91609#issuecomment-3036642580
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still experiencing this issue, I resolved it by installing `elfutils` **instead of** libelf. 
Having both causes this issue for me
