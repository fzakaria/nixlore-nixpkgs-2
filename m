From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse stops working when vmware guest is enabled
Date: Thu, 18 Mar 2021 19:36:45 +0000
Message-ID: <102388.c802233652@nixpkgs.nixlore.dev>
In-Reply-To: <102388@nixpkgs.nixlore.dev>
References: <102388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102388#issuecomment-802233652
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this. It does work if you login as `root` but fails if you log into a normal user account. It also fails in `gdm`.
