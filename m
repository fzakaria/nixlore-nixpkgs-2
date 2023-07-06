From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 08:16:56 +0000
Message-ID: <240014.c1623197381@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623197381
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about a patch of ld so it store directly a null timestamp. Instead of postprocessing it (and maybe forget one place to call the hooks). Cool to see buck take care of such details.
