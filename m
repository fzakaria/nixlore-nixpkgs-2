From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Fri, 22 Jul 2022 01:31:21 +0000
Message-ID: <176303.c1192089055@nixpkgs.nixlore.dev>
In-Reply-To: <176303@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#issuecomment-1192089055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. I did a quick test with https://github.com/NixOS/nixpkgs/pull/176303/commits/b21aca40f0f3fee72df3df8b4809c265f1ba7bdd, the launcher works great!

One issue I noticed, two of the built-in plugins calculator and file search are not working due to missing packages `fd` and `libqalculate`, is it a good idea to include these as optional inputs?
