From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Thu, 19 May 2022 14:42:30 +0000
Message-ID: <172928.c1131805753@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1131805753
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a backport, it's going to be hell to maintain, and users on stable versions of NixOS will probably just never get updates to Element.

----

@06kellyjac I'll pull in those changes, they look good. Why did you remove the `wget` for the `package.json` files though?
